import 'package:pulumi/pulumi.dart' as pulumi;

/// Preconfigured versioned expression. If this field is specified, config must also be specified. Available preconfigured expressions along with their requirements are: SRC_IPS_V1 - must specify the corresponding src_ip_range field in config.
enum SecurityPolicyRuleMatcherVersionedExprComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  firewall("FIREWALL"),
  srcIpsV1("SRC_IPS_V1");

  static SecurityPolicyRuleMatcherVersionedExprComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "FIREWALL" => .firewall,
    "SRC_IPS_V1" => .srcIpsV1,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyRuleMatcherVersionedExprComputeBeta value: $value',
    ),
  };
}
