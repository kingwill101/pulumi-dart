import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto Provisioning Details.
enum AutoProvisioningStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static AutoProvisioningStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown AutoProvisioningStatus value: $value'),
  };
}
