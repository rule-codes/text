public import Cardinal
public import Difference
public import Ordinal
public import Tagged

extension Text.Location {

    public struct Tracker: Sendable, Equatable, Hashable {

        public var line: Text.Line.Number

        /// The position where the current line starts.
        public var start: Text.Position

        @available(*, deprecated, renamed: "start")
        @inlinable
        public var lineStart: Text.Position {
            get { start }
            set { start = newValue }
        }

        @inlinable
        public init() {
            self.line = 1
            self.start = .zero
        }
    }
}

extension Text.Location.Tracker {

    /// Starts the next line after the newline at `position`; leaves the tracker unchanged when it throws.
    @inlinable
    public mutating func newline(at position: Text.Position) throws(Error) {
        guard line.underlying != UInt.max else { throw .lineNumberOverflow }
        let next: Text.Position
        do throws(Ordinal.Error) {
            next = try position + Text.Offset.one
        } catch {
            throw .lineStartOverflow
        }
        line = Text.Line.Number(line.underlying + 1)
        start = next
    }
}

extension Text.Location.Tracker {

    @inlinable
    public func location(at cursor: Text.Position) throws(Error) -> Text.Location {
        let bytes: Text.Count
        do throws(Text.Range.Error) {
            bytes = try Text.Range(start: start, end: cursor).count
        } catch {
            throw .beforeLineStart
        }
        let column: Cardinal
        do throws(Cardinal.Error) {
            column = try bytes.underlying.add.exact(.one)
        } catch {
            throw .columnOverflow
        }
        return Text.Location(line: line, column: Text.Line.Column(_unchecked: column))
    }
}
