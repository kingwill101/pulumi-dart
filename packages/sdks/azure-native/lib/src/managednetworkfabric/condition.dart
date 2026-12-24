import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify prefix-list bounds.
enum Condition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEqualTo("EqualTo"),
  valueGreaterThanOrEqualTo("GreaterThanOrEqualTo"),
  valueLesserThanOrEqualTo("LesserThanOrEqualTo"),
  valueRange("Range");

  static Condition fromValue(String value) => switch (value) {
    "EqualTo" => .valueEqualTo,
    "GreaterThanOrEqualTo" => .valueGreaterThanOrEqualTo,
    "LesserThanOrEqualTo" => .valueLesserThanOrEqualTo,
    "Range" => .valueRange,
    _ => throw ArgumentError('Unknown Condition value: $value'),
  };
}
