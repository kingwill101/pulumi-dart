import 'package:pulumi/pulumi.dart' as pulumi;

/// operator represents a key's relationship to a set of values. Valid operators are In and NotIn
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIn("In"),
  valueNotIn("NotIn"),
  valueExists("Exists"),
  valueDoesNotExist("DoesNotExist");

  static Operator fromValue(String value) => switch (value) {
    "In" => .valueIn,
    "NotIn" => .valueNotIn,
    "Exists" => .valueExists,
    "DoesNotExist" => .valueDoesNotExist,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
