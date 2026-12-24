import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the current operation.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  succeeded("Succeeded"),
  failed("Failed"),
  canceled("Canceled"),
  provisioning("Provisioning"),
  updating("Updating"),
  deleting("Deleting"),
  accepted("Accepted");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Succeeded" => .succeeded,
    "Failed" => .failed,
    "Canceled" => .canceled,
    "Provisioning" => .provisioning,
    "Updating" => .updating,
    "Deleting" => .deleting,
    "Accepted" => .accepted,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
