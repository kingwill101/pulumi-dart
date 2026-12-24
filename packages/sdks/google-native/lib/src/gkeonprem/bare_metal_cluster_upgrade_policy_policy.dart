import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies which upgrade policy to use.
enum BareMetalClusterUpgradePolicyPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nodePoolPolicyUnspecified("NODE_POOL_POLICY_UNSPECIFIED"),
  serial("SERIAL"),
  concurrent("CONCURRENT");

  static BareMetalClusterUpgradePolicyPolicy fromValue(String value) =>
      switch (value) {
        "NODE_POOL_POLICY_UNSPECIFIED" => .nodePoolPolicyUnspecified,
        "SERIAL" => .serial,
        "CONCURRENT" => .concurrent,
        _ => throw ArgumentError(
          'Unknown BareMetalClusterUpgradePolicyPolicy value: $value',
        ),
      };
}
