public import Cardinal
public import Ordinal
public import Tagged

extension Text.Line {

    public struct Map: Sendable {

        @usableFromInline
        internal let lineStarts: [Text.Position]

        @inlinable
        init(lineStarts: [Text.Position]) {
            self.lineStarts = lineStarts
        }
    }
}

extension Text.Line.Map {

    @inlinable
    public init?(validatingLineStarts lineStarts: [Text.Position]) {
        guard let first = lineStarts.first, first == .zero else { return nil }

        var previous = first
        for start in lineStarts.dropFirst() {
            guard previous < start else { return nil }
            previous = start
        }

        self.init(lineStarts: lineStarts)
    }
}

extension Text.Location {

    @inlinable
    init(of offset: Text.Position, line: Text.Line.Number, start: Text.Position) throws(Cardinal.Error) {
        let bytes = Cardinal(offset.underlying).subtract.saturating(Cardinal(start.underlying))

        self.init(line: line, column: Text.Line.Column(_unchecked: try bytes.add.exact(.one)))
    }
}

extension Text.Line.Map {

    @inlinable
    public var count: Int {
        lineStarts.count
    }
}

extension Text.Line.Map {

    @inlinable
    public func line(containing offset: Text.Position) -> Text.Line.Number {
        Text.Line.Number(UInt(bitPattern: starts(through: offset)))
    }

    @inlinable
    public func column(for offset: Text.Position) throws(Cardinal.Error) -> Text.Line.Column {
        try location(for: offset).column
    }

    @inlinable
    public func location(for offset: Text.Position) throws(Cardinal.Error) -> Text.Location {
        let count = starts(through: offset)
        let line = Text.Line.Number(UInt(bitPattern: count))
        return try Text.Location(of: offset, line: line, start: start(at: count &- 1))
    }

    @inlinable
    func starts(through offset: Text.Position) -> Int {
        var low = 0
        var high = lineStarts.count
        while low < high {
            let mid = low &+ (high &- low) / 2
            if start(at: mid) <= offset {
                low = mid &+ 1
            } else {
                high = mid
            }
        }
        return low
    }

    @inlinable
    @inline(__always)
    func start(at index: Int) -> Text.Position {
        lineStarts[index]
    }

    @inlinable
    public func offset(forLine line: Text.Line.Number) -> Text.Position? {
        guard line > 0, let index = Int(exactly: line.underlying &- 1), index < lineStarts.count else { return nil }
        return start(at: index)
    }
}

#if Byte
    public import Byte

    extension Text.Line.Map {

        @inlinable
        public init(scanning content: [Byte]) {
            var count = 1
            Self.scan(content[...], through: .max) { _ in count &+= 1 }
            var starts: [Text.Position] = []
            starts.reserveCapacity(count)
            starts.append(.zero)
            Self.scan(content[...], through: .max) { start in starts.append(Text.Position(_unchecked: Ordinal(start))) }
            self.init(lineStarts: starts)
        }

        @inlinable
        static func scan(_ content: ArraySlice<Byte>, through offset: UInt, _ body: (UInt) -> Void) {
            var end: UInt = 0
            var followsReturn = false
            for byte in content {
                if followsReturn, byte.bitPattern != 0x0A { body(end) }
                if end == offset { return }
                end &+= 1
                if byte.bitPattern == 0x0A { body(end) }
                followsReturn = byte.bitPattern == 0x0D
            }
            if followsReturn { body(end) }
        }
    }

    extension Text.Location {

        @inlinable
        public init(of index: ArraySlice<Byte>.Index, in content: ArraySlice<Byte>) {
            let index = Swift.min(Swift.max(index, content.startIndex), content.endIndex)
            let offset = UInt(bitPattern: index &- content.startIndex)
            var line: UInt = 1
            var start: UInt = 0
            Text.Line.Map.scan(content, through: offset) { next in
                line &+= 1
                start = next
            }
            self.init(
                line: Text.Line.Number(line),
                column: Text.Line.Column(_unchecked: Cardinal(offset &- start &+ 1))
            )
        }
    }
#endif

extension Text.Line.Map: Swift.Equatable {}
extension Text.Line.Map: Swift.Hashable {}
