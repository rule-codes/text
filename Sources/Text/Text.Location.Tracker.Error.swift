extension Text.Location.Tracker {

    public enum Error: Swift::Error, Hashable {

        case beforeLineStart

        case lineNumberOverflow

        case lineStartOverflow

        case columnOverflow
    }
}
