import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabled allows this resource to be accessed from both public and private networks, Disabled allows this resource to only be accessed via private endpoints
enum HostpoolPublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueEnabledForSessionHostsOnly("EnabledForSessionHostsOnly"),
  valueEnabledForClientsOnly("EnabledForClientsOnly");

  static HostpoolPublicNetworkAccess fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "EnabledForSessionHostsOnly" => .valueEnabledForSessionHostsOnly,
    "EnabledForClientsOnly" => .valueEnabledForClientsOnly,
    _ => throw ArgumentError(
      'Unknown HostpoolPublicNetworkAccess value: $value',
    ),
  };
}
