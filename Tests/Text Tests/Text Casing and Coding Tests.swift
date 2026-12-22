import Byte
import Foundation
import Testing
import Text

enum `Text Casing and Coding Tests` {}

extension `Text Casing and Coding Tests` {
    @Suite struct `Casing, coding and line scanning` {

        #if Casing
            @Test
            func `title case capitalises each word and keeps the spacing`() {
                #expect(Text.titlecased("hELLO  wORLD") == "Hello  World")
            }

            @Test
            func `sentence case capitalises the first letter alone`() {
                #expect(Text.sentencecased("hELLO World") == "Hello world")
                #expect(Text.sentencecased("").isEmpty)
            }
        #endif

        @Test
        func `a location is coded as its line and column numbers`() throws {
            let location = try JSONDecoder().decode(Text.Location.self, from: Data(#"{"line":3,"column":7}"#.utf8))
            #expect(location.description == "3:7")
            let again = try JSONDecoder().decode(Text.Location.self, from: JSONEncoder().encode(location))
            #expect(again == location)
        }
    }
}
