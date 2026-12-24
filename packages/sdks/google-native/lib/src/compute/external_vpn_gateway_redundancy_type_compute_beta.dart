import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the user-supplied redundancy type of this external VPN gateway.
enum ExternalVpnGatewayRedundancyTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  fourIpsRedundancy("FOUR_IPS_REDUNDANCY"),
  singleIpInternallyRedundant("SINGLE_IP_INTERNALLY_REDUNDANT"),
  twoIpsRedundancy("TWO_IPS_REDUNDANCY");

  static ExternalVpnGatewayRedundancyTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "FOUR_IPS_REDUNDANCY" => .fourIpsRedundancy,
        "SINGLE_IP_INTERNALLY_REDUNDANT" => .singleIpInternallyRedundant,
        "TWO_IPS_REDUNDANCY" => .twoIpsRedundancy,
        _ => throw ArgumentError(
          'Unknown ExternalVpnGatewayRedundancyTypeComputeBeta value: $value',
        ),
      };
}
