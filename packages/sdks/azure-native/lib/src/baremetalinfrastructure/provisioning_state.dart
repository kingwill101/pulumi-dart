import 'package:pulumi/pulumi.dart' as pulumi;

/// State of provisioning of the AzureBareMetalStorageInstance
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccepted("Accepted"),
  valueCreating("Creating"),
  valueUpdating("Updating"),
  valueFailed("Failed"),
  valueSucceeded("Succeeded"),
  valueDeleting("Deleting"),
  valueCanceled("Canceled"),
  valueMigrating("Migrating");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Accepted" => .valueAccepted,
    "Creating" => .valueCreating,
    "Updating" => .valueUpdating,
    "Failed" => .valueFailed,
    "Succeeded" => .valueSucceeded,
    "Deleting" => .valueDeleting,
    "Canceled" => .valueCanceled,
    "Migrating" => .valueMigrating,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
