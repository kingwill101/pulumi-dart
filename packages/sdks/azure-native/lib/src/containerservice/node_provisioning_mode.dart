import 'package:pulumi/pulumi.dart' as pulumi;

/// The node provisioning mode. If not specified, the default is Manual.
enum NodeProvisioningMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManual("Manual"),
  valueAuto("Auto");

  static NodeProvisioningMode fromValue(String value) => switch (value) {
    "Manual" => .valueManual,
    "Auto" => .valueAuto,
    _ => throw ArgumentError('Unknown NodeProvisioningMode value: $value'),
  };
}
