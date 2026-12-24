import 'package:pulumi/pulumi.dart' as pulumi;

/// Enables non-browsable property for SMB Shares. Only applicable for SMB/DualProtocol volume
enum SmbNonBrowsable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static SmbNonBrowsable fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown SmbNonBrowsable value: $value'),
  };
}
