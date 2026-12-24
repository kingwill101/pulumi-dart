import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the last operation.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  created("Created"),
  updated("Updated"),
  running("Running"),
  completed("Completed"),
  failed("Failed"),
  succeeded("Succeeded"),
  canceled("Canceled");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Created" => .created,
    "Updated" => .updated,
    "Running" => .running,
    "Completed" => .completed,
    "Failed" => .failed,
    "Succeeded" => .succeeded,
    "Canceled" => .canceled,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
