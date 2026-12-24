import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets provisioning state of the private endpoint connection
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSucceeded("Succeeded"),
  valueDeleting("Deleting"),
  valueFailed("Failed"),
  valuePending("Pending");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Succeeded" => .valueSucceeded,
    "Deleting" => .valueDeleting,
    "Failed" => .valueFailed,
    "Pending" => .valuePending,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
