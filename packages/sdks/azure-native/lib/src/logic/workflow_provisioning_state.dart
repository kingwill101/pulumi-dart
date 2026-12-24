import 'package:pulumi/pulumi.dart' as pulumi;

/// The provisioning state.
enum WorkflowProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueAccepted("Accepted"),
  valueRunning("Running"),
  valueReady("Ready"),
  valueCreating("Creating"),
  valueCreated("Created"),
  valueDeleting("Deleting"),
  valueDeleted("Deleted"),
  valueCanceled("Canceled"),
  valueFailed("Failed"),
  valueSucceeded("Succeeded"),
  valueMoving("Moving"),
  valueUpdating("Updating"),
  valueRegistering("Registering"),
  valueRegistered("Registered"),
  valueUnregistering("Unregistering"),
  valueUnregistered("Unregistered"),
  valueCompleted("Completed"),
  valueRenewing("Renewing"),
  valuePending("Pending"),
  valueWaiting("Waiting"),
  valueInProgress("InProgress");

  static WorkflowProvisioningState fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Accepted" => .valueAccepted,
    "Running" => .valueRunning,
    "Ready" => .valueReady,
    "Creating" => .valueCreating,
    "Created" => .valueCreated,
    "Deleting" => .valueDeleting,
    "Deleted" => .valueDeleted,
    "Canceled" => .valueCanceled,
    "Failed" => .valueFailed,
    "Succeeded" => .valueSucceeded,
    "Moving" => .valueMoving,
    "Updating" => .valueUpdating,
    "Registering" => .valueRegistering,
    "Registered" => .valueRegistered,
    "Unregistering" => .valueUnregistering,
    "Unregistered" => .valueUnregistered,
    "Completed" => .valueCompleted,
    "Renewing" => .valueRenewing,
    "Pending" => .valuePending,
    "Waiting" => .valueWaiting,
    "InProgress" => .valueInProgress,
    _ => throw ArgumentError('Unknown WorkflowProvisioningState value: $value'),
  };
}
