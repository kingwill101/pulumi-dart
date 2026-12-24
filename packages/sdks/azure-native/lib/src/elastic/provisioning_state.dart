import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state of the monitoring tag rules.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccepted("Accepted"),
  valueCreating("Creating"),
  valueUpdating("Updating"),
  valueDeleting("Deleting"),
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled"),
  valueDeleted("Deleted"),
  valueNotSpecified("NotSpecified");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Accepted" => .valueAccepted,
    "Creating" => .valueCreating,
    "Updating" => .valueUpdating,
    "Deleting" => .valueDeleting,
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    "Deleted" => .valueDeleted,
    "NotSpecified" => .valueNotSpecified,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
