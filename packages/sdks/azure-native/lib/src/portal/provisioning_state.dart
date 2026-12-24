import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state of the console.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueAccepted("Accepted"),
  valuePending("Pending"),
  valueUpdating("Updating"),
  valueCreating("Creating"),
  valueRepairing("Repairing"),
  valueFailed("Failed"),
  valueCanceled("Canceled"),
  valueSucceeded("Succeeded");

  static ProvisioningState fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Accepted" => .valueAccepted,
    "Pending" => .valuePending,
    "Updating" => .valueUpdating,
    "Creating" => .valueCreating,
    "Repairing" => .valueRepairing,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    "Succeeded" => .valueSucceeded,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
