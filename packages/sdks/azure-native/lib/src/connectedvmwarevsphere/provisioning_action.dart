import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the guest agent provisioning action.
enum ProvisioningAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInstall("install"),
  valueUninstall("uninstall"),
  valueRepair("repair");

  static ProvisioningAction fromValue(String value) => switch (value) {
    "install" => .valueInstall,
    "uninstall" => .valueUninstall,
    "repair" => .valueRepair,
    _ => throw ArgumentError('Unknown ProvisioningAction value: $value'),
  };
}
