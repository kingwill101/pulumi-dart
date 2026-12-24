import 'package:pulumi/pulumi.dart' as pulumi;

/// This signifies the networking tier used for configuring this address and can only take the following values: PREMIUM or STANDARD. Internal IP addresses are always Premium Tier; global external IP addresses are always Premium Tier; regional external IP addresses can be either Standard or Premium Tier. If this field is not specified, it is assumed to be PREMIUM.
enum GlobalAddressNetworkTierComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fixedStandard("FIXED_STANDARD"),
  premium("PREMIUM"),
  standard("STANDARD"),
  standardOverridesFixedStandard("STANDARD_OVERRIDES_FIXED_STANDARD");

  static GlobalAddressNetworkTierComputeBeta fromValue(String value) =>
      switch (value) {
        "FIXED_STANDARD" => .fixedStandard,
        "PREMIUM" => .premium,
        "STANDARD" => .standard,
        "STANDARD_OVERRIDES_FIXED_STANDARD" => .standardOverridesFixedStandard,
        _ => throw ArgumentError(
          'Unknown GlobalAddressNetworkTierComputeBeta value: $value',
        ),
      };
}
