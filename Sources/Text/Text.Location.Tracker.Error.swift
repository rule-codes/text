extension Text.Location.Tracker {

    public enum Error: Swift::Error, Hashable, Sendable {

        case beforeLineStart

        case lineNumberOverflow

        case lineStartOverflow

        case columnOverflow
    }
}
