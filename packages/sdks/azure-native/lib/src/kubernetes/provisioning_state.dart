import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state of the connected cluster resource.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled"),
  valueProvisioning("Provisioning"),
  valueUpdating("Updating"),
  valueDeleting("Deleting"),
  valueAccepted("Accepted");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    "Provisioning" => .valueProvisioning,
    "Updating" => .valueUpdating,
    "Deleting" => .valueDeleting,
    "Accepted" => .valueAccepted,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
