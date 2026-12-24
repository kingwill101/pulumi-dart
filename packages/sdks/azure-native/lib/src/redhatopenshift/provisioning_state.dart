import 'package:pulumi/pulumi.dart' as pulumi;

/// The cluster provisioning state.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAdminUpdating("AdminUpdating"),
  valueCanceled("Canceled"),
  valueCreating("Creating"),
  valueDeleting("Deleting"),
  valueFailed("Failed"),
  valueSucceeded("Succeeded"),
  valueUpdating("Updating");

  static ProvisioningState fromValue(String value) => switch (value) {
    "AdminUpdating" => .valueAdminUpdating,
    "Canceled" => .valueCanceled,
    "Creating" => .valueCreating,
    "Deleting" => .valueDeleting,
    "Failed" => .valueFailed,
    "Succeeded" => .valueSucceeded,
    "Updating" => .valueUpdating,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
