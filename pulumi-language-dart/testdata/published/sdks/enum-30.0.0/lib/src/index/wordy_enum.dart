import 'package:pulumi/pulumi.dart' as pulumi;

enum WordyEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAValueWithSpaces("A Value With Spaces."),
  valueItSGotApostrophes("It's got apostrophes"),
  valueUNDERSCOREPREFIX("_UNDERSCORE_PREFIX"),
  named("plain");

  static WordyEnum fromValue(String value) => switch (value) {
    "A Value With Spaces." => .valueAValueWithSpaces,
    "It's got apostrophes" => .valueItSGotApostrophes,
    "_UNDERSCORE_PREFIX" => .valueUNDERSCOREPREFIX,
    "plain" => .named,
    _ => throw ArgumentError('Unknown WordyEnum value: $value'),
  };
}
