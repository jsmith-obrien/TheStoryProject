import SwiftUI
import Combine

// MARK: - Dr. O'Brien Game Logic
// Pill-drop puzzle for the Sickbay screen. Originally "Dr. O'Mari" — renamed
// Dr. O'Brien because Joshua is an O'Brien, their son is Miles, and Miles
// O'Brien is the Chief on DS9. The whole back-cover Easter egg is a love note.
//
// Board: 8 columns × 16 rows. Pills are two halves with a tracked connection
// so they render as one capsule until a match breaks the bond. Match 4+ in a
// line clears; cascades multiply score.

// MARK: - Color

enum CapsuleColor: Int, CaseIterable {
    case amber, teal, violet

    var color: Color {
        switch self {
        case .amber:  return Color(red: 0.96, green: 0.65, blue: 0.20)
        case .teal:   return Color(red: 0.30, green: 0.78, blue: 0.82)
        case .violet: return Color(red: 0.66, green: 0.45, blue: 0.86)
        }
    }

    var darkColor: Color {
        switch self {
        case .amber:  return Color(red: 0.74, green: 0.42, blue: 0.06)
        case .teal:   return Color(red: 0.16, green: 0.50, blue: 0.58)
        case .violet: return Color(red: 0.42, green: 0.22, blue: 0.62)
        }
    }

    var glowColor: Color {
        switch self {
        case .amber:  return Color(red: 1.00, green: 0.82, blue: 0.45)
        case .teal:   return Color(red: 0.60, green: 0.95, blue: 1.00)
        case .violet: return Color(red: 0.86, green: 0.65, blue: 1.00)
        }
    }

    static func random() -> CapsuleColor {
        CapsuleColor.allCases.randomElement()!
    }
}

// MARK: - Cell Connection
// Tracks which side of a settled pill cell joins to its partner so we can
// render flat edges where two halves meet and rounded edges everywhere else.

enum CellConnection: Equatable {
    case none, up, down, left, right

    var delta: (Int, Int) {
        switch self {
        case .up:    return (-1, 0)
        case .down:  return (1, 0)
        case .left:  return (0, -1)
        case .right: return (0, 1)
        case .none:  return (0, 0)
        }
    }
}

// MARK: - Cell

struct BoardCell: Equatable {
    enum Kind: Equatable { case empty, virus, pill }

    var kind: Kind = .empty
    var color: CapsuleColor = .amber
    var connection: CellConnection = .none
    var clearing: Bool = false
}

// MARK: - Active Pill

struct ActivePill {
    var row: Int
    var col: Int
    var orientation: Int  // 0 horiz A-left, 1 vert A-top, 2 horiz A-right, 3 vert A-bottom
    var colorA: CapsuleColor
    var colorB: CapsuleColor

    var posA: (Int, Int) { (row, col) }
    var posB: (Int, Int) {
        switch orientation {
        case 0: return (row, col + 1)
        case 1: return (row + 1, col)
        case 2: return (row, col - 1)
        default: return (row - 1, col)
        }
    }

    var isHorizontal: Bool { orientation == 0 || orientation == 2 }

    var aConnection: CellConnection {
        switch orientation {
        case 0: return .right
        case 1: return .down
        case 2: return .left
        default: return .up
        }
    }

    var bConnection: CellConnection {
        switch orientation {
        case 0: return .left
        case 1: return .up
        case 2: return .right
        default: return .down
        }
    }

    mutating func rotateClockwise() { orientation = (orientation + 1) % 4 }
    mutating func rotateCounterClockwise() { orientation = (orientation + 3) % 4 }
}

// MARK: - Phase

enum GamePhase {
    case waiting, dropping, clearing, settling, paused, gameOver, victory
}

// MARK: - Game

final class DrOBrienGame: ObservableObject {
    static let cols = 8
    static let rows = 16

    @Published var board: [[BoardCell]] = DrOBrienGame.emptyBoard()
    @Published var activePill: ActivePill? = nil
    @Published var phase: GamePhase = .waiting
    @Published var score: Int = 0
    @Published var virusCount: Int = 0
    @Published var level: Int = 1
    @Published var chain: Int = 0
    @Published var lastChainBonus: Int = 0
    @Published var nextColors: (CapsuleColor, CapsuleColor) = (.amber, .teal)

    private var pausedPhase: GamePhase = .dropping
    private var timer: AnyCancellable?

    private var dropInterval: TimeInterval { max(0.16, 0.55 - Double(level - 1) * 0.04) }
    private var virusesForLevel: Int { min(60, 4 + level * 3) }

    // MARK: - Lifecycle

    func start(level: Int = 1) {
        self.level = level
        score = 0
        chain = 0
        lastChainBonus = 0
        board = DrOBrienGame.emptyBoard()
        placeViruses(count: virusesForLevel)
        nextColors = (.random(), .random())
        spawnPill()
        phase = .dropping
        startTimer()
    }

    func togglePause() {
        switch phase {
        case .dropping, .clearing, .settling:
            pausedPhase = phase
            phase = .paused
            timer?.cancel()
        case .paused:
            phase = pausedPhase
            if phase == .dropping { startTimer() }
        default:
            break
        }
    }

    // MARK: - Input

    func moveLeft() {
        guard phase == .dropping, var pill = activePill else { return }
        pill.col -= 1
        if canPlace(pill) { activePill = pill }
    }

    func moveRight() {
        guard phase == .dropping, var pill = activePill else { return }
        pill.col += 1
        if canPlace(pill) { activePill = pill }
    }

    /// Repeatedly nudge until the anchor's column reaches `targetCol` or hits an
    /// obstruction. Used by the drag-to-move gesture.
    func moveTo(col targetCol: Int) {
        guard phase == .dropping, let pill = activePill else { return }
        let diff = targetCol - pill.col
        if diff > 0 { for _ in 0..<diff { moveRight() } }
        else if diff < 0 { for _ in 0..<(-diff) { moveLeft() } }
    }

    func rotateClockwise() {
        guard phase == .dropping, var pill = activePill else { return }
        pill.rotateClockwise()
        if !canPlace(pill) {
            pill.col += 1
            if !canPlace(pill) {
                pill.col -= 2
                if !canPlace(pill) { return }
            }
        }
        activePill = pill
    }

    func rotateCounterClockwise() {
        guard phase == .dropping, var pill = activePill else { return }
        pill.rotateCounterClockwise()
        if !canPlace(pill) {
            pill.col += 1
            if !canPlace(pill) {
                pill.col -= 2
                if !canPlace(pill) { return }
            }
        }
        activePill = pill
    }

    func softDrop() {
        guard phase == .dropping else { return }
        tick()
    }

    func hardDrop() {
        guard phase == .dropping, var pill = activePill else { return }
        while canPlace(pill, offset: 1) { pill.row += 1 }
        activePill = pill
        landPill()
    }

    // MARK: - Timer

    private func startTimer() {
        timer?.cancel()
        timer = Timer.publish(every: dropInterval, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in self?.tick() }
    }

    private func tick() {
        guard phase == .dropping, var pill = activePill else { return }
        if canPlace(pill, offset: 1) {
            pill.row += 1
            activePill = pill
        } else {
            landPill()
        }
    }

    // MARK: - Land

    private func landPill() {
        guard let pill = activePill else { return }
        let (ar, ac) = pill.posA
        let (br, bc) = pill.posB

        var cellA = BoardCell(kind: .pill, color: pill.colorA)
        cellA.connection = pill.aConnection
        var cellB = BoardCell(kind: .pill, color: pill.colorB)
        cellB.connection = pill.bConnection

        board[ar][ac] = cellA
        board[br][bc] = cellB
        activePill = nil
        chain = 0

        let matches = findMatches()
        if matches.isEmpty {
            advanceOrSpawn()
        } else {
            chain += 1
            applyMatchScore(count: matches.count)
            clearMatches(matches)
        }
    }

    private func advanceOrSpawn() {
        if virusCount == 0 {
            phase = .victory
            score += 1000 * level
            timer?.cancel()
        } else {
            spawnPill()
            phase = .dropping
        }
    }

    private func applyMatchScore(count: Int) {
        let multiplier = 1 << max(chain - 1, 0)   // 1, 2, 4, 8, ...
        let points = count * 100 * multiplier
        score += points
        lastChainBonus = points
    }

    // MARK: - Match Detection

    private func findMatches() -> Set<[Int]> {
        var matched = Set<[Int]>()

        for r in 0..<Self.rows {
            var run: [(Int, Int)] = []
            var runColor: CapsuleColor? = nil
            for c in 0...Self.cols {
                let color: CapsuleColor? = (c < Self.cols && board[r][c].kind != .empty) ? board[r][c].color : nil
                if color == runColor, color != nil {
                    run.append((r, c))
                } else {
                    if run.count >= 4 { run.forEach { matched.insert([$0.0, $0.1]) } }
                    run = (color != nil) ? [(r, c)] : []
                    runColor = color
                }
            }
        }

        for c in 0..<Self.cols {
            var run: [(Int, Int)] = []
            var runColor: CapsuleColor? = nil
            for r in 0...Self.rows {
                let color: CapsuleColor? = (r < Self.rows && board[r][c].kind != .empty) ? board[r][c].color : nil
                if color == runColor, color != nil {
                    run.append((r, c))
                } else {
                    if run.count >= 4 { run.forEach { matched.insert([$0.0, $0.1]) } }
                    run = (color != nil) ? [(r, c)] : []
                    runColor = color
                }
            }
        }

        return matched
    }

    private func clearMatches(_ positions: Set<[Int]>) {
        phase = .clearing
        timer?.cancel()

        for pos in positions {
            let r = pos[0], c = pos[1]
            breakConnection(at: r, c: c)
            if board[r][c].kind == .virus { virusCount -= 1 }
            board[r][c].clearing = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.40) { [weak self] in
            guard let self else { return }
            for pos in positions { self.board[pos[0]][pos[1]] = BoardCell() }
            self.applyGravity()
        }
    }

    private func breakConnection(at r: Int, c: Int) {
        let conn = board[r][c].connection
        guard conn != .none else { return }
        let (dr, dc) = conn.delta
        let pr = r + dr, pc = c + dc
        if inBounds(pr, pc) { board[pr][pc].connection = .none }
        board[r][c].connection = .none
    }

    // MARK: - Gravity
    // Pills with both halves intact fall together. The bottom of a vertical
    // pair (connection .up) and the left of a horizontal pair (connection
    // .right) are the canonical drivers — the partner side is skipped.

    private func applyGravity() {
        phase = .settling
        var changed = true
        while changed {
            changed = false
            for r in stride(from: Self.rows - 1, through: 0, by: -1) {
                for c in 0..<Self.cols {
                    let cell = board[r][c]
                    guard cell.kind == .pill else { continue }

                    switch cell.connection {
                    case .none:
                        if tryFallSingle(r: r, c: c) { changed = true }
                    case .up:
                        if tryFallVerticalPair(bottomRow: r, col: c) { changed = true }
                    case .right:
                        if tryFallHorizontalPair(row: r, leftCol: c) { changed = true }
                    case .down, .left:
                        continue
                    }
                }
            }
        }

        let newMatches = findMatches()
        if newMatches.isEmpty {
            advanceOrSpawn()
            if phase == .dropping { startTimer() }
        } else {
            chain += 1
            applyMatchScore(count: newMatches.count)
            clearMatches(newMatches)
        }
    }

    private func tryFallSingle(r: Int, c: Int) -> Bool {
        guard r + 1 < Self.rows, board[r + 1][c].kind == .empty else { return false }
        board[r + 1][c] = board[r][c]
        board[r][c] = BoardCell()
        return true
    }

    private func tryFallVerticalPair(bottomRow r: Int, col c: Int) -> Bool {
        guard r + 1 < Self.rows, r - 1 >= 0,
              board[r + 1][c].kind == .empty else { return false }
        let topCell = board[r - 1][c]
        let bottomCell = board[r][c]
        board[r - 1][c] = BoardCell()
        board[r][c] = topCell
        board[r + 1][c] = bottomCell
        return true
    }

    private func tryFallHorizontalPair(row r: Int, leftCol c: Int) -> Bool {
        guard c + 1 < Self.cols, r + 1 < Self.rows,
              board[r + 1][c].kind == .empty,
              board[r + 1][c + 1].kind == .empty else { return false }
        let left = board[r][c]
        let right = board[r][c + 1]
        board[r][c] = BoardCell()
        board[r][c + 1] = BoardCell()
        board[r + 1][c] = left
        board[r + 1][c + 1] = right
        return true
    }

    // MARK: - Spawn

    private func spawnPill() {
        let (cA, cB) = nextColors
        nextColors = (.random(), .random())
        let pill = ActivePill(
            row: 0,
            col: Self.cols / 2 - 1,
            orientation: 0,
            colorA: cA,
            colorB: cB
        )
        if canPlace(pill) {
            activePill = pill
        } else {
            phase = .gameOver
            timer?.cancel()
        }
    }

    private func canPlace(_ pill: ActivePill, offset: Int = 0) -> Bool {
        let (ar, ac) = pill.posA
        let (br, bc) = pill.posB
        let ar2 = ar + offset, br2 = br + offset
        return inBounds(ar2, ac) && inBounds(br2, bc)
            && board[ar2][ac].kind == .empty
            && board[br2][bc].kind == .empty
    }

    private func inBounds(_ r: Int, _ c: Int) -> Bool {
        r >= 0 && r < Self.rows && c >= 0 && c < Self.cols
    }

    // MARK: - Virus Placement
    // Stays out of the top 4 rows so a fresh pill always has room to spawn.
    // Skips placements that would create an instant 3-in-a-row (one more would
    // auto-match before the player got a chance).

    private func placeViruses(count: Int) {
        virusCount = 0
        var placed = 0
        var attempts = 0
        while placed < count && attempts < 800 {
            attempts += 1
            let r = Int.random(in: 4..<Self.rows)
            let c = Int.random(in: 0..<Self.cols)
            guard board[r][c].kind == .empty else { continue }
            let color = CapsuleColor.random()
            guard !wouldCreateLine(at: r, c: c, color: color) else { continue }
            board[r][c] = BoardCell(kind: .virus, color: color)
            virusCount += 1
            placed += 1
        }
    }

    private func wouldCreateLine(at r: Int, c: Int, color: CapsuleColor) -> Bool {
        var hCount = 1
        var ci = c - 1
        while ci >= 0 && board[r][ci].kind != .empty && board[r][ci].color == color {
            hCount += 1; ci -= 1
        }
        ci = c + 1
        while ci < Self.cols && board[r][ci].kind != .empty && board[r][ci].color == color {
            hCount += 1; ci += 1
        }
        if hCount >= 3 { return true }

        var vCount = 1
        var ri = r - 1
        while ri >= 0 && board[ri][c].kind != .empty && board[ri][c].color == color {
            vCount += 1; ri -= 1
        }
        ri = r + 1
        while ri < Self.rows && board[ri][c].kind != .empty && board[ri][c].color == color {
            vCount += 1; ri += 1
        }
        return vCount >= 3
    }

    private static func emptyBoard() -> [[BoardCell]] {
        Array(repeating: Array(repeating: BoardCell(), count: cols), count: rows)
    }
}
