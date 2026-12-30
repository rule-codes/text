# text

Use this package when a lexer, parser or diagnostic needs to name places in source text by byte offset and report them as human-readable line:column locations.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/text", branch: "main")`
- `.product(name: "Text", package: "text")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Text` (library)

## Traits

- `Casing`
- `Byte`
- `Ownership`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Text

- `Text` (enum)
- `Text.Borrowed` (typealias)
- `Text.Count` (typealias)
- `Text.Line` (enum)
- `Text.Line.Column` (typealias)
- `Text.Line.Map` (struct)
- `Text.Line.Number` (struct)
- `Text.Line.Number.Underlying` (typealias)
- `Text.Location` (struct)
- `Text.Location.Tracker` (struct)
- `Text.Location.Tracker.Error` (enum)
- `Text.Offset` (typealias)
- `Text.Position` (typealias)
- `Text.Range` (struct)
- `Text.Range.Error` (enum)
