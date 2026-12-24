import 'package:pulumi/pulumi.dart' as pulumi;

enum InstanceSuspensionReasonsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  suspensionReasonUnspecified("SUSPENSION_REASON_UNSPECIFIED"),
  customerManagedKeyIssue("CUSTOMER_MANAGED_KEY_ISSUE");

  static InstanceSuspensionReasonsItem fromValue(String value) =>
      switch (value) {
        "SUSPENSION_REASON_UNSPECIFIED" => .suspensionReasonUnspecified,
        "CUSTOMER_MANAGED_KEY_ISSUE" => .customerManagedKeyIssue,
        _ => throw ArgumentError(
          'Unknown InstanceSuspensionReasonsItem value: $value',
        ),
      };
}
