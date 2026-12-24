import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Endpoint VNet Policies.
enum PrivateEndpointVNetPolicies(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueBasic("Basic");

  static PrivateEndpointVNetPolicies fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Basic" => .valueBasic,
    _ => throw ArgumentError(
      'Unknown PrivateEndpointVNetPolicies value: $value',
    ),
  };
}
