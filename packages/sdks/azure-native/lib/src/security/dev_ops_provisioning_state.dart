import 'package:pulumi/pulumi.dart' as pulumi;

/// The provisioning state of the resource.
///
/// Pending - Provisioning pending.
/// Failed - Provisioning failed.
/// Succeeded - Successful provisioning.
/// Canceled - Provisioning canceled.
/// PendingDeletion - Deletion pending.
/// DeletionSuccess - Deletion successful.
/// DeletionFailure - Deletion failure.
enum DevOpsProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled"),
  valuePending("Pending"),
  valuePendingDeletion("PendingDeletion"),
  valueDeletionSuccess("DeletionSuccess"),
  valueDeletionFailure("DeletionFailure");

  static DevOpsProvisioningState fromValue(String value) => switch (value) {
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    "Pending" => .valuePending,
    "PendingDeletion" => .valuePendingDeletion,
    "DeletionSuccess" => .valueDeletionSuccess,
    "DeletionFailure" => .valueDeletionFailure,
    _ => throw ArgumentError('Unknown DevOpsProvisioningState value: $value'),
  };
}
