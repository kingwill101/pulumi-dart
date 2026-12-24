import 'package:pulumi/pulumi.dart' as pulumi;

/// Preconfigured versioned expression. If this field is specified, config must also be specified. Available preconfigured expressions along with their requirements are: SRC_IPS_V1 - must specify the corresponding src_ip_range field in config.
enum SecurityPolicyRuleMatcherVersionedExprComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  srcIpsV1("SRC_IPS_V1");

  static SecurityPolicyRuleMatcherVersionedExprComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "SRC_IPS_V1" => .srcIpsV1,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyRuleMatcherVersionedExprComputeV1 value: $value',
    ),
  };
}
