import 'package:pulumi/pulumi.dart' as pulumi;

enum InstanceSuspensionReasonItemSqladminV1beta4(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sqlSuspensionReasonUnspecified("SQL_SUSPENSION_REASON_UNSPECIFIED"),
  billingIssue("BILLING_ISSUE"),
  legalIssue("LEGAL_ISSUE"),
  operationalIssue("OPERATIONAL_ISSUE"),
  kmsKeyIssue("KMS_KEY_ISSUE");

  static InstanceSuspensionReasonItemSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_SUSPENSION_REASON_UNSPECIFIED" => .sqlSuspensionReasonUnspecified,
        "BILLING_ISSUE" => .billingIssue,
        "LEGAL_ISSUE" => .legalIssue,
        "OPERATIONAL_ISSUE" => .operationalIssue,
        "KMS_KEY_ISSUE" => .kmsKeyIssue,
        _ => throw ArgumentError(
          'Unknown InstanceSuspensionReasonItemSqladminV1beta4 value: $value',
        ),
      };
}
