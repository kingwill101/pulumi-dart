import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the provisioning state.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled"),
  valueCreating("Creating"),
  valueDeleting("Deleting"),
  valueUpdating("Updating");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    "Creating" => .valueCreating,
    "Deleting" => .valueDeleting,
    "Updating" => .valueUpdating,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
