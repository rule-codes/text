public import Cardinal
public import Tagged

extension Text {

    public enum Line {}
}

extension Text.Line {

    public typealias Column = Tagged<Text.Line, Cardinal>
}
