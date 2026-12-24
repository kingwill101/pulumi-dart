import 'package:pulumi/pulumi.dart' as pulumi;

/// The network tier to use when automatically reserving NAT IP addresses. Must be one of: PREMIUM, STANDARD. If not specified, then the current project-level default tier is used.
enum RouterNatAutoNetworkTierComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fixedStandard("FIXED_STANDARD"),
  premium("PREMIUM"),
  standard("STANDARD"),
  standardOverridesFixedStandard("STANDARD_OVERRIDES_FIXED_STANDARD");

  static RouterNatAutoNetworkTierComputeBeta fromValue(String value) =>
      switch (value) {
        "FIXED_STANDARD" => .fixedStandard,
        "PREMIUM" => .premium,
        "STANDARD" => .standard,
        "STANDARD_OVERRIDES_FIXED_STANDARD" => .standardOverridesFixedStandard,
        _ => throw ArgumentError(
          'Unknown RouterNatAutoNetworkTierComputeBeta value: $value',
        ),
      };
}
