import 'package:pulumi/pulumi.dart' as pulumi;

/// This signifies the networking tier used for configuring this access configuration and can only take the following values: PREMIUM, STANDARD. If an AccessConfig is specified without a valid external IP address, an ephemeral IP will be created with this networkTier. If an AccessConfig with a valid external IP address is specified, it must match that of the networkTier associated with the Address resource owning that IP.
enum AccessConfigNetworkTierComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fixedStandard("FIXED_STANDARD"),
  premium("PREMIUM"),
  standard("STANDARD"),
  standardOverridesFixedStandard("STANDARD_OVERRIDES_FIXED_STANDARD");

  static AccessConfigNetworkTierComputeBeta fromValue(String value) =>
      switch (value) {
        "FIXED_STANDARD" => .fixedStandard,
        "PREMIUM" => .premium,
        "STANDARD" => .standard,
        "STANDARD_OVERRIDES_FIXED_STANDARD" => .standardOverridesFixedStandard,
        _ => throw ArgumentError(
          'Unknown AccessConfigNetworkTierComputeBeta value: $value',
        ),
      };
}
