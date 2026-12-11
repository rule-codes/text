public import Interval

extension Text.Range {

    public enum Error: Swift::Error, Hashable, Sendable {

        case reversed

        case overflow
    }
}

extension Text.Range.Error {

    @inlinable
    init(_ error: Interval.Discrete<Text.Position>.Error) {
        switch error {
        case .reversed: self = .reversed
        case .overflow: self = .overflow
        }
    }
}
