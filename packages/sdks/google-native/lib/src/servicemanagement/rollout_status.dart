import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of this rollout. Readonly. In case of a failed rollout, the system will automatically rollback to the current Rollout version. Readonly.
enum RolloutStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rolloutStatusUnspecified("ROLLOUT_STATUS_UNSPECIFIED"),
  inProgress("IN_PROGRESS"),
  success("SUCCESS"),
  cancelled("CANCELLED"),
  failed("FAILED"),
  pending("PENDING"),
  failedRolledBack("FAILED_ROLLED_BACK");

  static RolloutStatus fromValue(String value) => switch (value) {
    "ROLLOUT_STATUS_UNSPECIFIED" => .rolloutStatusUnspecified,
    "IN_PROGRESS" => .inProgress,
    "SUCCESS" => .success,
    "CANCELLED" => .cancelled,
    "FAILED" => .failed,
    "PENDING" => .pending,
    "FAILED_ROLLED_BACK" => .failedRolledBack,
    _ => throw ArgumentError('Unknown RolloutStatus value: $value'),
  };
}
