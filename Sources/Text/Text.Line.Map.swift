public import Cardinal
public import Difference
public import Ordinal
public import Tagged

extension Text.Line {

    public struct Map: Sendable {

        @usableFromInline
        internal let lineStarts: [Text.Position]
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

        self.lineStarts = lineStarts
    }
}

extension Text.Location {

    @inlinable
    init(of offset: Text.Position, line: Text.Line.Number, start: Text.Position) throws(Cardinal.Error) {
        let displacement: Text.Offset = offset - start

        self.init(line: line, column: Text.Line.Column(_unchecked: try displacement.difference.magnitude.value.add.exact(.one)))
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

        var low = 0
        var high = lineStarts.count
        while low < high {
            let mid = low + (high - low) / 2
            if lineStarts[mid] <= offset {
                low = mid + 1
            } else {
                high = mid
            }
        }

        return Text.Line.Number(UInt(low))
    }

    @inlinable
    public func column(for offset: Text.Position) throws(Cardinal.Error) -> Text.Line.Column {
        let lineNumber = line(containing: offset)
        let lineIndex = Int(lineNumber.underlying) - 1
        let lineStart = lineStarts[lineIndex]

        let displacement: Text.Offset = offset - lineStart

        return Text.Line.Column(
            _unchecked: try displacement.difference.magnitude.value.add.exact(.one)
        )
    }

    @inlinable
    public func location(for offset: Text.Position) throws(Cardinal.Error) -> Text.Location {
        let lineNumber = line(containing: offset)
        let lineIndex = Int(lineNumber.underlying) - 1
        return try Text.Location(of: offset, line: lineNumber, start: lineStarts[lineIndex])
    }

    @inlinable
    public func offset(forLine line: Text.Line.Number) -> Text.Position? {
        guard line.underlying > 0, line.underlying <= UInt(lineStarts.count) else {
            return nil
        }
        let index = Int(line.underlying - 1)
        return lineStarts[index]
    }
}

#if Byte
    public import Byte

    extension Text.Line.Map {

        @inlinable
        public init(scanning content: [Byte]) {
            var count = 1
            Self.scan(content[...]) { _ in count += 1 }
            var starts: [Text.Position] = []
            starts.reserveCapacity(count)
            starts.append(.zero)
            Self.scan(content[...]) { start in starts.append(Text.Position(_unchecked: Ordinal(UInt(start)))) }
            guard let map = Self(validatingLineStarts: starts) else {
                preconditionFailure()
            }
            self = map
        }

        @inlinable
        static func scan(_ content: ArraySlice<Byte>, _ body: (Int) -> Void) {
            var index = content.startIndex
            while index < content.endIndex {
                let byte = content[index]
                if byte.bitPattern == 0x0A {
                    body(index - content.startIndex + 1)
                } else if byte.bitPattern == 0x0D {
                    if index + 1 < content.endIndex && content[index + 1].bitPattern == 0x0A {
                        index += 1
                    }
                    body(index - content.startIndex + 1)
                }
                index += 1
            }
        }
    }

    extension Text.Location {

        @inlinable
        public init(of index: ArraySlice<Byte>.Index, in content: ArraySlice<Byte>) {
            let offset = Swift.min(Swift.max(index, content.startIndex), content.endIndex) - content.startIndex
            var line: UInt = 1
            var start = 0
            Text.Line.Map.scan(content) { next in
                guard next <= offset else { return }
                line += 1
                start = next
            }
            self.init(
                line: Text.Line.Number(line),
                column: Text.Line.Column(_unchecked: Cardinal(UInt(offset - start)).add.saturating(.one))
            )
        }
    }
#endif

extension Text.Line.Map: Swift.Equatable {}
extension Text.Line.Map: Swift.Hashable {}
