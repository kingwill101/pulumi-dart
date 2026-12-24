import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to apply to the result of conditions. Default and currently only supported value is `AND`.
enum GooglePrivacyDlpV2ExpressionsLogicalOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logicalOperatorUnspecified("LOGICAL_OPERATOR_UNSPECIFIED"),
  and("AND");

  static GooglePrivacyDlpV2ExpressionsLogicalOperator fromValue(String value) =>
      switch (value) {
        "LOGICAL_OPERATOR_UNSPECIFIED" => .logicalOperatorUnspecified,
        "AND" => .and,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2ExpressionsLogicalOperator value: $value',
        ),
      };
}
