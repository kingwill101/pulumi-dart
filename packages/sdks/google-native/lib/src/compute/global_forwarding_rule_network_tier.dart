import 'package:pulumi/pulumi.dart' as pulumi;

/// This signifies the networking tier used for configuring this load balancer and can only take the following values: PREMIUM, STANDARD. For regional ForwardingRule, the valid values are PREMIUM and STANDARD. For GlobalForwardingRule, the valid value is PREMIUM. If this field is not specified, it is assumed to be PREMIUM. If IPAddress is specified, this value must be equal to the networkTier of the Address.
enum GlobalForwardingRuleNetworkTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fixedStandard("FIXED_STANDARD"),
  premium("PREMIUM"),
  select("SELECT"),
  standard("STANDARD"),
  standardOverridesFixedStandard("STANDARD_OVERRIDES_FIXED_STANDARD");

  static GlobalForwardingRuleNetworkTier fromValue(String value) =>
      switch (value) {
        "FIXED_STANDARD" => .fixedStandard,
        "PREMIUM" => .premium,
        "SELECT" => .select,
        "STANDARD" => .standard,
        "STANDARD_OVERRIDES_FIXED_STANDARD" => .standardOverridesFixedStandard,
        _ => throw ArgumentError(
          'Unknown GlobalForwardingRuleNetworkTier value: $value',
        ),
      };
}
