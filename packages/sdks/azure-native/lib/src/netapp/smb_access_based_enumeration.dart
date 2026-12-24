import 'package:pulumi/pulumi.dart' as pulumi;

/// Enables access-based enumeration share property for SMB Shares. Only applicable for SMB/DualProtocol volume
enum SmbAccessBasedEnumeration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static SmbAccessBasedEnumeration fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown SmbAccessBasedEnumeration value: $value'),
  };
}
