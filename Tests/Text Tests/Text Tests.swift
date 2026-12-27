import Cardinal
import Difference
import Ordinal
import Tagged
import Testing
import Text

#if Byte
    import Byte
#endif

enum `Text Tests` {}

extension `Text Tests` {
    @Suite
    struct `Text positions preserve byte offsets through arithmetic ordering and formatting` {

        @Test
        func `zero is byte offset 0`() {
            let position = Text.Position.zero
            #expect(position == 0)
        }

        @Test
        func `A text position preserves its integer literal value`() {
            let position: Text.Position = 42
            #expect(position == 42)
        }

        @Test
        func `Text positions compare in byte offset order`() {
            let a: Text.Position = 10
            let b: Text.Position = 20
            #expect(a < b)
            #expect(a <= b)
            #expect(b > a)
            #expect(b >= a)
            #expect(a == 10)
        }

        @Test
        func `subtraction returns typed offset`() throws {
            let a: Text.Position = 25
            let b: Text.Position = 10
            let offset: Text.Offset = a - b
            #expect(offset == Text.Offset(15))
        }

        @Test
        func `Adding a text offset advances a position and zero preserves it`() throws {
            let position: Text.Position = 10
            let offset = Text.Offset(5)
            #expect(try position + offset == 15)
            #expect(try position + Text.Offset.zero == position)
        }

        @Test
        func `Equal text positions share a hash and occupy one set entry`() {
            let a: Text.Position = 42
            let b: Text.Position = 42
            #expect(a.hashValue == b.hashValue)

            var set: Set<Text.Position> = [a, b]
            #expect(set.count == 1)
            let c: Text.Position = 99
            set.insert(c)
            #expect(set.count == 2)
        }

        @Test
        func `Text position descriptions contain their numeric byte offsets`() {
            let pos: Text.Position = 42
            #expect(pos.description == "42")
            #expect(Text.Position.zero.description == "0")
        }
    }
}

extension `Text Tests`.`Text positions preserve byte offsets through arithmetic ordering and formatting` {
    @Suite struct `No text position unit cases are defined` {}

    @Suite struct `No text position boundary cases are defined` {}

    @Suite struct `No text position integration cases are defined` {}
}

extension `Text Tests` {
    @Suite
    struct `Text offsets preserve signed differences through equality ordering and formatting` {

        @Test
        func `The zero text offset equals an offset constructed from zero`() {
            #expect(Text.Offset.zero == Text.Offset(0))
        }

        @Test
        func `Equal signed integer inputs construct equal text offsets`() {
            #expect(Text.Offset(42) == Text.Offset(42))
            #expect(Text.Offset(-5) == Text.Offset(-5))
        }

        @Test
        func `Text offsets order negative zero and positive differences`() {
            let a = Text.Offset(-1)
            let b = Text.Offset(0)
            let c = Text.Offset(1)
            #expect(a < b)
            #expect(b < c)
        }

        @Test
        func `Text offset equality distinguishes different differences`() {
            let a = Text.Offset(10)
            let b = Text.Offset(10)
            let c = Text.Offset(11)
            #expect(a == b)
            #expect(a != c)
        }

        @Test
        func `Equal text offsets occupy one set entry`() {
            let a = Text.Offset(5)
            let b = Text.Offset(5)
            let set: Set<Text.Offset> = [a, b]
            #expect(set.count == 1)
        }

        @Test
        func `A text offset exposes its stored difference`() {
            let offset = Text.Offset(42)

            #expect(offset.difference == Difference(42))
        }

        @Test
        func `Text offset descriptions preserve signed numeric values`() {
            #expect(Text.Offset(15).description == "15")
            #expect(Text.Offset(-3).description == "-3")
        }
    }
}

extension `Text Tests`.`Text offsets preserve signed differences through equality ordering and formatting` {
    @Suite struct `No text offset unit cases are defined` {}

    @Suite struct `No text offset boundary cases are defined` {}

    @Suite struct `No text offset integration cases are defined` {}
}

extension `Text Tests` {
    @Suite
    struct `Text counts preserve magnitudes through comparison conversion and formatting` {

        @Test
        func `A text count preserves its integer literal value`() {
            let count: Text.Count = 42
            #expect(count == 42)
        }

        @Test
        func `A text offset magnitude supplies the corresponding text count`() {
            let offset = Text.Offset(15)
            let count: Text.Count = offset.magnitude.map(\.value)
            #expect(count == 15)
        }

        @Test
        func `Text counts compare in magnitude order`() {
            let a: Text.Count = 5
            let b: Text.Count = 10
            #expect(a < b)
            #expect(b > a)
        }

        @Test
        func `Equal numeric values construct equal text counts`() {
            let a: Text.Count = 10
            let b: Text.Count = 10
            #expect(a == b)
        }

        @Test
        func `Converting a text count to Int preserves its value`() throws {
            let count: Text.Count = 42
            #expect(try Int(count) == 42)
        }

        @Test
        func `A text count description contains its numeric value`() {
            let count: Text.Count = 15
            #expect(count.description == "15")
        }
    }
}

extension `Text Tests`.`Text counts preserve magnitudes through comparison conversion and formatting` {
    @Suite struct `No text count unit cases are defined` {}

    @Suite struct `No text count boundary cases are defined` {}

    @Suite struct `No text count integration cases are defined` {}
}

extension `Text Tests` {
    @Suite
    struct `Text ranges preserve bounds counts and half open membership` {

        @Test
        func `Text range construction preserves explicit start and end positions`() throws {
            let range = try Text.Range(start: 10, end: 20)
            #expect(range.start == 10)
            #expect(range.end == 20)
        }

        @Test
        func `Text range construction adds the count to its start position`() throws {
            let range = try Text.Range(start: 10, count: 15)
            #expect(range.start == 10)
            #expect(range.end == 25)
        }

        @Test
        func `count returns Text.Count`() throws {
            let range = try Text.Range(start: 10, end: 25)
            #expect(range.count == 15)
        }

        @Test
        func `A text range with equal bounds is empty and has zero count`() throws {
            let range = try Text.Range(start: 10, end: 10)
            #expect(range.isEmpty)
            #expect(range.count == 0)
        }

        @Test
        func `non-empty range is not empty`() throws {
            let range = try Text.Range(start: 0, end: 1)
            #expect(!range.isEmpty)
        }

        @Test
        func `Text range membership includes the start and excludes the end`() throws {
            let range = try Text.Range(start: 10, end: 20)
            #expect(range.contains(10))
            #expect(range.contains(15))
            #expect(range.contains(19))
            #expect(!range.contains(20))
            #expect(!range.contains(9))
            #expect(!range.contains(25))
        }

        @Test
        func `Text range equality distinguishes different bounds`() throws {
            let a = try Text.Range(start: 10, end: 20)
            let b = try Text.Range(start: 10, end: 20)
            let c = try Text.Range(start: 10, end: 21)
            #expect(a == b)
            #expect(a != c)
        }

        @Test
        func `Equal text ranges occupy one set entry and distinct ranges add another`() throws {
            let a = try Text.Range(start: 10, end: 20)
            let b = try Text.Range(start: 10, end: 20)
            var set: Set<Text.Range> = [a, b]
            #expect(set.count == 1)
            set.insert(try Text.Range(start: 0, end: 5))
            #expect(set.count == 2)
        }

        @Test
        func `Text range descriptions use half open interval notation`() throws {
            let range = try Text.Range(start: 10, end: 20)
            #expect(range.description == "10..<20")
        }

        @Test
        func `A text range with zero bounds is empty and preserves both bounds`() throws {
            let range = try Text.Range(start: .zero, end: .zero)
            #expect(range.isEmpty)
            #expect(range.start == .zero)
            #expect(range.end == .zero)
        }

        @Test
        func `Text ranges preserve the full unsigned extent through both constructors`() throws {
            let last = Text.Position(_unchecked: Ordinal(UInt.max))
            let count = Text.Count(_unchecked: Cardinal(UInt.max))
            let endpoints = try Text.Range(start: .zero, end: last)
            let counted = try Text.Range(start: .zero, count: count)

            #expect(endpoints.start == .zero)
            #expect(endpoints.end == last)
            #expect(endpoints.count == count)
            #expect(!endpoints.isEmpty)
            #expect(endpoints.contains(.zero))
            #expect(endpoints.contains(Text.Position(_unchecked: Ordinal(UInt.max - 1))))
            #expect(!endpoints.contains(last))
            #expect(endpoints == counted)
            #expect(endpoints.hashValue == counted.hashValue)
            #expect(Set([endpoints, counted]).count == 1)
            #expect(endpoints.description == "0..<\(UInt.max)")
        }

        @Test
        func `Both text range constructors accept an empty extent at the greatest position`() throws {
            let last = Text.Position(_unchecked: Ordinal(UInt.max))
            let endpoints = try Text.Range(start: last, end: last)
            let counted = try Text.Range(start: last, count: .zero)

            #expect(endpoints == counted)
            #expect(endpoints.start == last)
            #expect(endpoints.end == last)
            #expect(endpoints.count == .zero)
            #expect(endpoints.isEmpty)
            #expect(!endpoints.contains(last))
            #expect(!endpoints.contains(Text.Position(_unchecked: Ordinal(UInt.max - 1))))
            #expect(endpoints.description == "\(UInt.max)..<\(UInt.max)")
        }

        @Test
        func `A text range count may end exactly at the greatest position from a nonzero start`() throws {
            let count = Text.Count(_unchecked: Cardinal(UInt.max - 1))
            let range = try Text.Range(start: 1, count: count)

            #expect(range.start == 1)
            #expect(range.end == Text.Position(_unchecked: Ordinal(UInt.max)))
            #expect(range.count == count)
            #expect(!range.contains(.zero))
            #expect(range.contains(1))
            #expect(!range.contains(range.end))
        }

        @Test
        func `Text exports discrete intervals with its position and count domains`() throws {
            let interval: Interval.Discrete<Text.Position> = try Interval.Discrete(
                start: 3,
                count: Text.Count(4)
            )
            let count: Text.Count = interval.count

            #expect(interval.start == 3)
            #expect(interval.end == 7)
            #expect(count == 4)
        }

        @Test
        func `Text range construction throws reversed when the end precedes the start`() {
            #expect(throws: Text.Range.Error.reversed) {
                _ = try Text.Range(start: 2, end: 1)
            }
        }

        @Test
        func `Text range construction throws overflow when the exclusive end is not representable`() {
            let last = Text.Position(_unchecked: Ordinal(UInt.max))
            #expect(throws: Text.Range.Error.overflow) {
                _ = try Text.Range(start: last, count: .one)
            }
        }
    }
}

extension `Text Tests`.`Text ranges preserve bounds counts and half open membership` {
    @Suite struct `No text range unit cases are defined` {}

    @Suite struct `No text range boundary cases are defined` {}

    @Suite struct `No text range integration cases are defined` {}
}

extension `Text Tests` {
    @Suite
    struct `Text location trackers preserve current line byte coordinates and enforce their domain` {

        @Test
        func `A new text location tracker starts at line one column one`() throws {
            let tracker = Text.Location.Tracker()

            #expect(tracker.line == 1)
            #expect(tracker.start == .zero)
            #expect(try tracker.location(at: .zero) == Text.Location(line: 1, column: 1))
        }

        @Test
        func `Text location tracker columns count UTF8 bytes from one`() throws {
            let tracker = Text.Location.Tracker()
            let cursor = Text.Position(_unchecked: Ordinal(UInt("é🦊".utf8.count)))

            #expect(try tracker.location(at: cursor) == Text.Location(line: 1, column: 7))
        }

        @Test
        func `LF and empty line transitions start the next line after the reported byte`() throws {
            var tracker = Text.Location.Tracker()
            try tracker.newline(at: 2)

            #expect(tracker.start == 3)
            #expect(try tracker.location(at: 3) == Text.Location(line: 2, column: 1))

            try tracker.newline(at: 3)

            #expect(tracker.start == 4)
            #expect(try tracker.location(at: 4) == Text.Location(line: 3, column: 1))
            #expect(try tracker.location(at: 6) == Text.Location(line: 3, column: 3))
        }

        @Test
        func `Text location queries may repeat and move backward within the current line`() throws {
            var tracker = Text.Location.Tracker()
            try tracker.newline(at: 4)

            #expect(try tracker.location(at: 10) == Text.Location(line: 2, column: 6))
            #expect(try tracker.location(at: 7) == Text.Location(line: 2, column: 3))
            #expect(try tracker.location(at: 7) == Text.Location(line: 2, column: 3))
            #expect(try tracker.location(at: 5) == Text.Location(line: 2, column: 1))
        }

        @Test
        func `Public text location tracker state can be restored to an earlier line`() throws {
            var tracker = Text.Location.Tracker()
            let saved = tracker
            tracker.line = 42
            tracker.start = 100

            #expect(try tracker.location(at: 102) == Text.Location(line: 42, column: 3))

            tracker.line = saved.line
            tracker.start = saved.start

            #expect(tracker == saved)
            #expect(try tracker.location(at: .zero) == Text.Location(line: 1, column: 1))
        }

        @Test
        func `Text location trackers preserve the greatest representable one based column`() throws {
            var tracker = Text.Location.Tracker()
            let beforeLast = Text.Position(_unchecked: Ordinal(UInt.max - 1))
            let last = Text.Position(_unchecked: Ordinal(UInt.max))
            let column = Text.Line.Column(_unchecked: Cardinal(UInt.max))

            #expect(try tracker.location(at: beforeLast) == Text.Location(line: 1, column: column))

            tracker.start = 1

            #expect(try tracker.location(at: last) == Text.Location(line: 1, column: column))
        }

        @Test
        func `A text location tracker line can start at the greatest position`() throws {
            var tracker = Text.Location.Tracker()
            try tracker.newline(at: Text.Position(_unchecked: Ordinal(UInt.max - 1)))
            let last = Text.Position(_unchecked: Ordinal(UInt.max))

            #expect(tracker.start == last)
            #expect(try tracker.location(at: last) == Text.Location(line: 2, column: 1))
        }

        @Test
        func `Text location queries throw for a position before the current line start`() throws {
            var tracker = Text.Location.Tracker()
            try tracker.newline(at: 4)
            #expect(throws: Text.Location.Tracker.Error.beforeLineStart) {
                _ = try tracker.location(at: 4)
            }
        }

        @Test
        func `Text location queries throw when the one based column is not representable`() {
            let tracker = Text.Location.Tracker()
            #expect(throws: Text.Location.Tracker.Error.columnOverflow) {
                _ = try tracker.location(at: Text.Position(_unchecked: Ordinal(UInt.max)))
            }
        }

        @Test
        func `Text location newline transitions throw and keep state when the next line start is not representable`() {
            var tracker = Text.Location.Tracker()
            #expect(throws: Text.Location.Tracker.Error.lineStartOverflow) {
                try tracker.newline(at: Text.Position(_unchecked: Ordinal(UInt.max)))
            }
            #expect(tracker == Text.Location.Tracker())
        }

        @Test
        func `Text location newline transitions throw and keep state when the next line number is not representable`() {
            var tracker = Text.Location.Tracker()
            tracker.line = Text.Line.Number(UInt.max)
            let saved = tracker
            #expect(throws: Text.Location.Tracker.Error.lineNumberOverflow) {
                try tracker.newline(at: .zero)
            }
            #expect(tracker == saved)
        }
    }
}

extension `Text Tests` {
    @Suite
    struct `Text line numbers validate signed inputs and preserve numeric values` {

        @Test
        func `Text line number construction preserves an unsigned integer`() {
            let number = Text.Line.Number(1)
            #expect(number.underlying == 1)
        }

        @Test
        func `A text line number preserves its integer literal value`() {
            let number: Text.Line.Number = 42
            #expect(number.underlying == 42)
        }

        @Test
        func `Exact text line number construction accepts signed zero`() {
            let value: Int = 0
            let number = Text.Line.Number(exactly: value)
            #expect(number?.underlying == 0)
        }

        @Test
        func `Exact text line number construction preserves a positive signed integer`() {
            let value: Int = 5
            let number = Text.Line.Number(exactly: value)
            #expect(number?.underlying == 5)
        }

        @Test
        func `init exactly — negative returns nil`() {
            let value: Int = -1
            #expect(Text.Line.Number(exactly: value) == nil)
        }

        @Test
        func `Text line numbers compare in numeric order`() {
            let a: Text.Line.Number = 1
            let b: Text.Line.Number = 10
            #expect(a < b)
            #expect(b > a)
            #expect(a <= a)
        }

        @Test
        func `Text line number equality distinguishes different numeric values`() {
            let a: Text.Line.Number = 5
            let b: Text.Line.Number = 5
            let c: Text.Line.Number = 6
            #expect(a == b)
            #expect(a != c)
        }

        @Test
        func `Equal text line numbers occupy one set entry and distinct numbers add another`() {
            let a: Text.Line.Number = 5
            let b: Text.Line.Number = 5
            var set: Set<Text.Line.Number> = [a, b]
            #expect(set.count == 1)
            set.insert(10)
            #expect(set.count == 2)
        }

        @Test
        func `A text line number description contains its numeric value`() {
            let number: Text.Line.Number = 42
            #expect(number.description == "42")
        }

    }
}

extension `Text Tests`.`Text line numbers validate signed inputs and preserve numeric values` {
    @Suite struct `No text line number unit cases are defined` {}

    @Suite struct `No text line number boundary cases are defined` {}

    @Suite struct `No text line number integration cases are defined` {}
}

extension `Text Tests` {
    @Suite
    struct `Text locations preserve coordinates and compare lines before columns` {

        @Test
        func `Text location construction preserves its line and column`() {
            let location = Text.Location(
                line: 5,
                column: Text.Line.Column(_unchecked: Cardinal(10))
            )
            #expect(location.line == 5)
            #expect(location.column == 10)
        }

        @Test
        func `description is line:column`() {
            let location = Text.Location(
                line: 42,
                column: Text.Line.Column(_unchecked: Cardinal(17))
            )
            #expect(location.description == "42:17")
        }

        @Test
        func `Text locations compare different lines before considering columns`() {
            let a = Text.Location(
                line: 1,
                column: Text.Line.Column(_unchecked: Cardinal(99))
            )
            let b = Text.Location(
                line: 2,
                column: Text.Line.Column(_unchecked: .one)
            )
            #expect(a < b)
        }

        @Test
        func `Text locations on the same line compare their columns`() {
            let a = Text.Location(
                line: 5,
                column: Text.Line.Column(_unchecked: .one)
            )
            let b = Text.Location(
                line: 5,
                column: Text.Line.Column(_unchecked: Cardinal(10))
            )
            #expect(a < b)
        }

        @Test
        func `Equal text locations do not order before each other`() {
            let a = Text.Location(
                line: 5,
                column: Text.Line.Column(_unchecked: Cardinal(10))
            )
            let b = Text.Location(
                line: 5,
                column: Text.Line.Column(_unchecked: Cardinal(10))
            )
            #expect(a == b)
            #expect(!(a < b))
        }

        @Test
        func `Equal text locations occupy one set entry`() {
            let a = Text.Location(
                line: 1,
                column: Text.Line.Column(_unchecked: .one)
            )
            let b = Text.Location(
                line: 1,
                column: Text.Line.Column(_unchecked: .one)
            )
            let set: Set<Text.Location> = [a, b]
            #expect(set.count == 1)
        }

    }
}

extension `Text Tests`.`Text locations preserve coordinates and compare lines before columns` {
    @Suite struct `No text location unit cases are defined` {}

    @Suite struct `No text location boundary cases are defined` {}

    @Suite struct `No text location integration cases are defined` {}
}

extension `Text Tests` {
    @Suite
    struct `Text line maps validate starts and map positions to lines and columns` {

        private func lineMap(_ lineStarts: [Text.Position]) -> Text.Line.Map {
            Text.Line.Map(validatingLineStarts: lineStarts)!
        }

        @Test
        func `validated line starts preserve typed positions`() throws {
            let map = try #require(Text.Line.Map(validatingLineStarts: [.zero, 4, 9]))

            #expect(map.count == 3)
            #expect(map.offset(forLine: 1) == Text.Position.zero)
            #expect(map.offset(forLine: 2) == Text.Position(4))
            #expect(map.offset(forLine: 3) == Text.Position(9))
        }

        @Test(
            arguments: [
                [] as [Text.Position],
                [1],
                [0, 4, 4],
                [0, 5, 3],
            ]
        )
        func `invalid line starts are rejected`(_ lineStarts: [Text.Position]) {
            #expect(Text.Line.Map(validatingLineStarts: lineStarts) == nil)
        }

        @Test
        func `Text line maps count columns from one within each line`() throws {

            let map = lineMap([0, 4])

            #expect(try map.column(for: 0) == 1)

            #expect(try map.column(for: 2) == 3)

            #expect(try map.column(for: 4) == 1)

            #expect(try map.column(for: 6) == 3)
        }

        @Test
        func `Text line maps compose the corresponding line column and description`() throws {

            let map = lineMap([0, 4])
            let location = try map.location(for: 6)
            #expect(location.line == 2)
            #expect(location.column == 3)
            #expect(location.description == "2:3")
        }

        #if Byte
            @Test(arguments: ["", "ab", "ab\ncd\r\nef\rg\n", "\r\n\r\n\n\r"])
            func `a location found by scanning is the one a line map finds`(_ text: String) throws {
                let content = text.utf8.map { Byte(bitPattern: $0) }
                let map = Text.Line.Map(scanning: content)
                let shifted = ([Byte(bitPattern: 0x0A)] + content).dropFirst()

                for offset in 0...content.count {
                    let expected = try map.location(for: Text.Position(_unchecked: Ordinal(UInt(offset))))
                    #expect(Text.Location(of: offset, in: content[...]) == expected)
                    #expect(Text.Location(of: shifted.startIndex + offset, in: shifted) == expected)
                }
            }

            @Test
            func `an index outside the content has the location of the nearest end`() {
                let content = "ab\ncd".utf8.map { Byte(bitPattern: $0) }[1...]

                #expect(Text.Location(of: Int.min, in: content) == Text.Location(line: 1, column: 1))
                #expect(Text.Location(of: 0, in: content) == Text.Location(line: 1, column: 1))
                #expect(Text.Location(of: Int.max, in: content) == Text.Location(line: 2, column: 3))
            }
        #endif

        @Test
        func `every position lies on the last line that starts at or before it`() {
            let starts: [UInt] = [0, 1, 4, 5, 9, 12, 20]
            for count in 1...starts.count {
                let map = lineMap(starts.prefix(count).map { Text.Position(_unchecked: Ordinal($0)) })
                for offset in 0...UInt(21) {
                    let line = map.line(containing: Text.Position(_unchecked: Ordinal(offset)))
                    #expect(line == Text.Line.Number(UInt(starts.prefix(count).filter { $0 <= offset }.count)))
                }
            }
        }

        @Test
        func `a column past the largest count is an error`() throws {
            let last = Text.Position(_unchecked: Ordinal(UInt.max))

            #expect(throws: Cardinal.Error.overflow) { try lineMap([0]).column(for: last) }
            #expect(throws: Cardinal.Error.overflow) { try lineMap([0]).location(for: last) }
            #expect(try lineMap([0, 1]).location(for: last) == Text.Location(line: 2, column: Text.Line.Column(_unchecked: Cardinal.max)))
        }

        @Test
        func `Text line maps return the start position for a valid line`() {

            let map = lineMap([0, 4])
            #expect(map.offset(forLine: 1) == 0)
            #expect(map.offset(forLine: 2) == 4)
        }

        @Test
        func `Text line maps return nil for lines outside the stored range`() {
            let map = lineMap([.zero])
            #expect(map.offset(forLine: 0) == nil)
            #expect(map.offset(forLine: 2) == nil)
        }

        @Test(arguments: [UInt(Int.max), UInt(Int.max) + 1, UInt.max])
        func `Out of range line numbers return nil throughout the unsigned domain`(_ value: UInt) {
            let map = lineMap([.zero, 4])
            #expect(map.offset(forLine: Text.Line.Number(value)) == nil)
        }

        @Test
        func `Line start lookups preserve byte positions beyond the signed limit`() {
            let last = Text.Position(_unchecked: Ordinal(UInt.max))
            let map = lineMap([.zero, last])
            #expect(map.offset(forLine: 1) == .zero)
            #expect(map.offset(forLine: 2) == last)
            #expect(map.offset(forLine: 3) == nil)
        }

    }
}

extension `Text Tests`.`Text line maps validate starts and map positions to lines and columns` {
    @Suite struct `No text line map unit cases are defined` {}

    @Suite struct `No text line map boundary cases are defined` {}

    @Suite struct `No text line map integration cases are defined` {}
}
