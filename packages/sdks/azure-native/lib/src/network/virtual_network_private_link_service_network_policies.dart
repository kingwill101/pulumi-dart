import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or Disable apply network policies on private link service in the subnet.
enum VirtualNetworkPrivateLinkServiceNetworkPolicies(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static VirtualNetworkPrivateLinkServiceNetworkPolicies fromValue(
    String value,
  ) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown VirtualNetworkPrivateLinkServiceNetworkPolicies value: $value',
    ),
  };
}
