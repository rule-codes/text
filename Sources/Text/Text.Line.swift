public import Cardinal
public import Tagged

extension Text {

    public enum Line {}
}

extension Text.Line {

    /// A one-based column, counted in bytes from the start of its line.
    public typealias Column = Tagged<Text.Line, Cardinal>
}
