import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or Sets Default Storage Firewall configuration information. Not allowed in Serverless ComputeMode workspace.
enum DefaultStorageFirewall(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static DefaultStorageFirewall fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown DefaultStorageFirewall value: $value'),
  };
}
