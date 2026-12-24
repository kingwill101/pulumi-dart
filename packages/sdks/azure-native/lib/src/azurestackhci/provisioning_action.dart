import 'package:pulumi/pulumi.dart' as pulumi;

/// The guest agent provisioning action.
enum ProvisioningAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  install("install"),
  uninstall("uninstall"),
  repair("repair");

  static ProvisioningAction fromValue(String value) => switch (value) {
    "install" => .install,
    "uninstall" => .uninstall,
    "repair" => .repair,
    _ => throw ArgumentError('Unknown ProvisioningAction value: $value'),
  };
}
