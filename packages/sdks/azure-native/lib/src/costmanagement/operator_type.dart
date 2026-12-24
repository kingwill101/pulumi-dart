import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to use for comparison.
enum OperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIn("In"),
  valueContains("Contains");

  static OperatorType fromValue(String value) => switch (value) {
    "In" => .valueIn,
    "Contains" => .valueContains,
    _ => throw ArgumentError('Unknown OperatorType value: $value'),
  };
}
