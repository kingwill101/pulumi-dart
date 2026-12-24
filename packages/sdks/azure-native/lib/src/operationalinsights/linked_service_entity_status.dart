import 'package:pulumi/pulumi.dart' as pulumi;

/// The provisioning state of the linked service.
enum LinkedServiceEntityStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSucceeded("Succeeded"),
  valueDeleting("Deleting"),
  valueProvisioningAccount("ProvisioningAccount"),
  valueUpdating("Updating");

  static LinkedServiceEntityStatus fromValue(String value) => switch (value) {
    "Succeeded" => .valueSucceeded,
    "Deleting" => .valueDeleting,
    "ProvisioningAccount" => .valueProvisioningAccount,
    "Updating" => .valueUpdating,
    _ => throw ArgumentError('Unknown LinkedServiceEntityStatus value: $value'),
  };
}
