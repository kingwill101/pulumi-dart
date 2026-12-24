import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource provisioning state.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled"),
  valueAccepted("Accepted"),
  valueProvisioning("Provisioning"),
  valueDeleting("Deleting");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    "Accepted" => .valueAccepted,
    "Provisioning" => .valueProvisioning,
    "Deleting" => .valueDeleting,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
