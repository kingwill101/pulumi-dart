import 'package:pulumi/pulumi.dart' as pulumi;

/// The comparison operator.
enum OperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equalTo("EqualTo"),
  greaterThan("GreaterThan"),
  greaterThanOrEqualTo("GreaterThanOrEqualTo");

  static OperatorType fromValue(String value) => switch (value) {
    "EqualTo" => .equalTo,
    "GreaterThan" => .greaterThan,
    "GreaterThanOrEqualTo" => .greaterThanOrEqualTo,
    _ => throw ArgumentError('Unknown OperatorType value: $value'),
  };
}
