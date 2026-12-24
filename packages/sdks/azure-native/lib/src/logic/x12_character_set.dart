import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 character set.
enum X12CharacterSet(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueBasic("Basic"),
  valueExtended("Extended"),
  valueUTF8("UTF8");

  static X12CharacterSet fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Basic" => .valueBasic,
    "Extended" => .valueExtended,
    "UTF8" => .valueUTF8,
    _ => throw ArgumentError('Unknown X12CharacterSet value: $value'),
  };
}
