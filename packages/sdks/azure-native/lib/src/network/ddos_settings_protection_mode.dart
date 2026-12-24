import 'package:pulumi/pulumi.dart' as pulumi;

/// The DDoS protection mode of the public IP
enum DdosSettingsProtectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVirtualNetworkInherited("VirtualNetworkInherited"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DdosSettingsProtectionMode fromValue(String value) => switch (value) {
    "VirtualNetworkInherited" => .valueVirtualNetworkInherited,
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown DdosSettingsProtectionMode value: $value',
    ),
  };
}
