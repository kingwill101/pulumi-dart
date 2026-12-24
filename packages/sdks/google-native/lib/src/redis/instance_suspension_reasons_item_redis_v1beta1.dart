import 'package:pulumi/pulumi.dart' as pulumi;

enum InstanceSuspensionReasonsItemRedisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  suspensionReasonUnspecified("SUSPENSION_REASON_UNSPECIFIED"),
  customerManagedKeyIssue("CUSTOMER_MANAGED_KEY_ISSUE");

  static InstanceSuspensionReasonsItemRedisV1beta1 fromValue(String value) =>
      switch (value) {
        "SUSPENSION_REASON_UNSPECIFIED" => .suspensionReasonUnspecified,
        "CUSTOMER_MANAGED_KEY_ISSUE" => .customerManagedKeyIssue,
        _ => throw ArgumentError(
          'Unknown InstanceSuspensionReasonsItemRedisV1beta1 value: $value',
        ),
      };
}
