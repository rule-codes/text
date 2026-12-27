#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Testing
    import Text

    extension Allocations {
        static let start = Text.Position(_unchecked: Ordinal(2))
        static let end = Text.Position(_unchecked: Ordinal(7))
        static let location = Text.Location(line: 2, column: Text.Line.Column(_unchecked: Cardinal(3)))
        static let later = Text.Location(line: 4, column: Text.Line.Column(_unchecked: Cardinal.one))
        static let content: [Byte] = Array("ab\ncd\r\nef\n".utf8).map { Byte(bitPattern: $0) }
        static let lineStarts = [
            Text.Position(_unchecked: Ordinal(0)),
            Text.Position(_unchecked: Ordinal(3)),
            Text.Position(_unchecked: Ordinal(7)),
        ]
        static let map = Text.Line.Map(scanning: Self.content)
        static let range: Text.Range? = {
            do { return try Text.Range(start: Allocations.start, end: Allocations.end) } catch { return nil }
        }()
        static let encodedLocation = Data(#"{"line":2,"column":3}"#.utf8)

        @Test
        func `Text Location init by hand`() {
            Self.record("Text.Location.init(line:column:)", expected: 0) {
                Benchmark.consume(Text.Location(line: 2, column: Text.Line.Column(_unchecked: Cardinal(3))))
            }
        }

        @Test
        func `Text Location less than by hand`() {
            Self.record("Text.Location.<(_:_:)", expected: 0) { Benchmark.consume(Self.location < Self.later) }
        }

        @Test
        func `Text Location description by hand`() {
            Self.record("Text.Location.description", expected: 1) { Benchmark.consume(Self.location.description) }
        }

        @Test
        func `Text Location encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Text.Location.encode(to:)", expected: 9) {
                do { Benchmark.consume(try encoder.encode(Self.location)) } catch {}
            }
        }

        @Test
        func `Text Location decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Text.Location.init(from:)", expected: 11) {
                do { Benchmark.consume(try decoder.decode(Text.Location.self, from: Self.encodedLocation)) } catch {}
            }
        }

        @Test
        func `Text Location Tracker location by hand`() {
            let tracker = Text.Location.Tracker()
            Self.record("Text.Location.Tracker.location(at:)", expected: 0) {
                do { Benchmark.consume(try tracker.location(at: Self.end)) } catch {}
            }
        }

        @Test
        func `Text Location Tracker newline by hand`() {
            Self.record("Text.Location.Tracker.newline(at:)", expected: 0) {
                var tracker = Text.Location.Tracker()
                do { try tracker.newline(at: Self.start) } catch {}
                Benchmark.consume(tracker)
            }
        }

        @Test
        func `Text Line Map column by hand`() {
            Self.record("Text.Line.Map.column(for:)", expected: 0) {
                do { Benchmark.consume(try Self.map.column(for: Self.end)) } catch {}
            }
        }

        @Test
        func `Text Line Map line by hand`() {
            Self.record("Text.Line.Map.line(containing:)", expected: 0) {
                Benchmark.consume(Self.map.line(containing: Self.end))
            }
        }

        @Test
        func `Text Line Map location by hand`() {
            Self.record("Text.Line.Map.location(for:)", expected: 0) {
                do { Benchmark.consume(try Self.map.location(for: Self.end)) } catch {}
            }
        }

        @Test
        func `Text Location init of in by hand`() {
            Self.record("Text.Location.init(of:in:)", expected: 0) {
                Benchmark.consume(Text.Location(of: Self.content.endIndex, in: Self.content[...]))
            }
        }

        @Test
        func `Text Line Map count by hand`() {
            Self.record("Text.Line.Map.count", expected: 0) { Benchmark.consume(Self.map.count) }
        }

        @Test
        func `Text Line Map offset by hand`() {
            Self.record("Text.Line.Map.offset(forLine:)", expected: 0) { Benchmark.consume(Self.map.offset(forLine: 2)) }
        }

        @Test
        func `Text Line Map init scanning by hand`() {
            Self.record("Text.Line.Map.init(scanning:)", expected: 1) {
                Benchmark.consume(Text.Line.Map(scanning: Self.content))
            }
        }

        @Test
        func `Text Line Map init validating by hand`() {
            Self.record("Text.Line.Map.init(validatingLineStarts:)", expected: 0) {
                Benchmark.consume(Text.Line.Map(validatingLineStarts: Self.lineStarts))
            }
        }

        @Test
        func `Text Range init start end by hand`() {
            Self.record("Text.Range.init(start:end:)", expected: 0) {
                do { Benchmark.consume(try Text.Range(start: Self.start, end: Self.end)) } catch {}
            }
        }

        @Test
        func `Text Range init start count by hand`() {
            Self.record("Text.Range.init(start:count:)", expected: 0) {
                do { Benchmark.consume(try Text.Range(start: Self.start, count: Text.Count(_unchecked: Cardinal(5)))) } catch {}
            }
        }

        @Test
        func `Text Range contains by hand`() {
            Self.record("Text.Range.contains(_:)", expected: 0) {
                Benchmark.consume(Self.range?.contains(Self.start))
            }
        }

        @Test
        func `Text Range count by hand`() {
            Self.record("Text.Range.count", expected: 0) { Benchmark.consume(Self.range?.count) }
        }

        @Test
        func `Text Range description by hand`() {
            Self.record("Text.Range.description", expected: 1) { Benchmark.consume(Self.range?.description) }
        }

        @Test
        func `Text Range end by hand`() {
            Self.record("Text.Range.end", expected: 0) { Benchmark.consume(Self.range?.end) }
        }

        @Test
        func `Text Range isEmpty by hand`() {
            Self.record("Text.Range.isEmpty", expected: 0) { Benchmark.consume(Self.range?.isEmpty) }
        }

        @Test
        func `Text Range start by hand`() {
            Self.record("Text.Range.start", expected: 0) { Benchmark.consume(Self.range?.start) }
        }

        @Test
        func `Text titlecased by hand`() {
            Self.record("Text.titlecased(_:)", expected: 1) { Benchmark.consume(Text.titlecased("hello world")) }
        }

        @Test
        func `Text sentencecased by hand`() {
            Self.record("Text.sentencecased(_:)", expected: 1) { Benchmark.consume(Text.sentencecased("hello world")) }
        }
    }
#endif
