import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to apply to the collection of conditions.
enum GooglePrivacyDlpV2PubSubExpressionsLogicalOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logicalOperatorUnspecified("LOGICAL_OPERATOR_UNSPECIFIED"),
  or("OR"),
  and("AND");

  static GooglePrivacyDlpV2PubSubExpressionsLogicalOperator fromValue(
    String value,
  ) => switch (value) {
    "LOGICAL_OPERATOR_UNSPECIFIED" => .logicalOperatorUnspecified,
    "OR" => .or,
    "AND" => .and,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2PubSubExpressionsLogicalOperator value: $value',
    ),
  };
}
