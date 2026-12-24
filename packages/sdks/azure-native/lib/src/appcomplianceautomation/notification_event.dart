import 'package:pulumi/pulumi.dart' as pulumi;

/// notification event.
enum NotificationEvent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  generateSnapshotSuccess("generate_snapshot_success"),
  generateSnapshotFailed("generate_snapshot_failed"),
  assessmentFailure("assessment_failure"),
  reportConfigurationChanges("report_configuration_changes"),
  reportDeletion("report_deletion");

  static NotificationEvent fromValue(String value) => switch (value) {
    "generate_snapshot_success" => .generateSnapshotSuccess,
    "generate_snapshot_failed" => .generateSnapshotFailed,
    "assessment_failure" => .assessmentFailure,
    "report_configuration_changes" => .reportConfigurationChanges,
    "report_deletion" => .reportDeletion,
    _ => throw ArgumentError('Unknown NotificationEvent value: $value'),
  };
}
