import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not to restrict outbound network access.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
enum ClusterNetworkAccessFlag(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ClusterNetworkAccessFlag fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ClusterNetworkAccessFlag value: $value'),
  };
}
