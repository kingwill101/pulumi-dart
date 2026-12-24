import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines values for OperationProvisioningState.
enum OperationProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  inProgress("InProgress"),
  succeeded("Succeeded"),
  failed("Failed"),
  canceled("Canceled"),
  pending("Pending"),
  disabled("Disabled");

  static OperationProvisioningState fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "InProgress" => .inProgress,
    "Succeeded" => .succeeded,
    "Failed" => .failed,
    "Canceled" => .canceled,
    "Pending" => .pending,
    "Disabled" => .disabled,
    _ => throw ArgumentError(
      'Unknown OperationProvisioningState value: $value',
    ),
  };
}
