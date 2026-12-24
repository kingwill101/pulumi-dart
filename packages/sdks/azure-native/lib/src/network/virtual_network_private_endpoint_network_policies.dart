import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or Disable apply network policies on private end point in the subnet.
enum VirtualNetworkPrivateEndpointNetworkPolicies(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueNetworkSecurityGroupEnabled("NetworkSecurityGroupEnabled"),
  valueRouteTableEnabled("RouteTableEnabled");

  static VirtualNetworkPrivateEndpointNetworkPolicies fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        "NetworkSecurityGroupEnabled" => .valueNetworkSecurityGroupEnabled,
        "RouteTableEnabled" => .valueRouteTableEnabled,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkPrivateEndpointNetworkPolicies value: $value',
        ),
      };
}
