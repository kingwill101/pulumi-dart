import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or Disable apply network policies on private link service in the subnet.
enum PrivateLinkServiceNetworkPolicies(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static PrivateLinkServiceNetworkPolicies fromValue(String value) =>
      switch (value) {
        "enabled" => .valueEnabled,
        "disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown PrivateLinkServiceNetworkPolicies value: $value',
        ),
      };
}
