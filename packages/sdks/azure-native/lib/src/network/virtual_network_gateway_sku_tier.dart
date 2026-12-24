import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway SKU tier.
enum VirtualNetworkGatewaySkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueHighPerformance("HighPerformance"),
  valueStandard("Standard"),
  valueUltraPerformance("UltraPerformance"),
  valueVpnGw1("VpnGw1"),
  valueVpnGw2("VpnGw2"),
  valueVpnGw3("VpnGw3"),
  valueVpnGw4("VpnGw4"),
  valueVpnGw5("VpnGw5"),
  valueVpnGw1AZ("VpnGw1AZ"),
  valueVpnGw2AZ("VpnGw2AZ"),
  valueVpnGw3AZ("VpnGw3AZ"),
  valueVpnGw4AZ("VpnGw4AZ"),
  valueVpnGw5AZ("VpnGw5AZ"),
  valueErGw1AZ("ErGw1AZ"),
  valueErGw2AZ("ErGw2AZ"),
  valueErGw3AZ("ErGw3AZ"),
  valueErGwScale("ErGwScale");

  static VirtualNetworkGatewaySkuTier fromValue(String value) =>
      switch (value) {
        "Basic" => .valueBasic,
        "HighPerformance" => .valueHighPerformance,
        "Standard" => .valueStandard,
        "UltraPerformance" => .valueUltraPerformance,
        "VpnGw1" => .valueVpnGw1,
        "VpnGw2" => .valueVpnGw2,
        "VpnGw3" => .valueVpnGw3,
        "VpnGw4" => .valueVpnGw4,
        "VpnGw5" => .valueVpnGw5,
        "VpnGw1AZ" => .valueVpnGw1AZ,
        "VpnGw2AZ" => .valueVpnGw2AZ,
        "VpnGw3AZ" => .valueVpnGw3AZ,
        "VpnGw4AZ" => .valueVpnGw4AZ,
        "VpnGw5AZ" => .valueVpnGw5AZ,
        "ErGw1AZ" => .valueErGw1AZ,
        "ErGw2AZ" => .valueErGw2AZ,
        "ErGw3AZ" => .valueErGw3AZ,
        "ErGwScale" => .valueErGwScale,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkGatewaySkuTier value: $value',
        ),
      };
}
