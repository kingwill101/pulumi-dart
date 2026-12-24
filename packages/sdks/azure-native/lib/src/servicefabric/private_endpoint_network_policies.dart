import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or Disable apply network policies on private end point in the subnet.
enum PrivateEndpointNetworkPolicies(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static PrivateEndpointNetworkPolicies fromValue(String value) =>
      switch (value) {
        "enabled" => .valueEnabled,
        "disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointNetworkPolicies value: $value',
        ),
      };
}
