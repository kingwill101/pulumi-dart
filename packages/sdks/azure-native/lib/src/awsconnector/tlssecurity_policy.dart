import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum TLSSecurityPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  policyMinTLS10201907("Policy-Min-TLS-1-0-2019-07"),
  policyMinTLS12201907("Policy-Min-TLS-1-2-2019-07"),
  policyMinTLS12PFS202310("Policy-Min-TLS-1-2-PFS-2023-10");

  static TLSSecurityPolicy fromValue(String value) => switch (value) {
    "Policy-Min-TLS-1-0-2019-07" => .policyMinTLS10201907,
    "Policy-Min-TLS-1-2-2019-07" => .policyMinTLS12201907,
    "Policy-Min-TLS-1-2-PFS-2023-10" => .policyMinTLS12PFS202310,
    _ => throw ArgumentError('Unknown TLSSecurityPolicy value: $value'),
  };
}
