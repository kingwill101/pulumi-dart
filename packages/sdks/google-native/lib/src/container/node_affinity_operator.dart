import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator for NodeAffinity.
enum NodeAffinityOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  operatorUnspecified("OPERATOR_UNSPECIFIED"),
  in_("IN"),
  notIn("NOT_IN");

  static NodeAffinityOperator fromValue(String value) => switch (value) {
    "OPERATOR_UNSPECIFIED" => .operatorUnspecified,
    "IN" => .in_,
    "NOT_IN" => .notIn,
    _ => throw ArgumentError('Unknown NodeAffinityOperator value: $value'),
  };
}
