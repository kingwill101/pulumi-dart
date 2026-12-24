// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of a metadata restore operation.
class const RestoreResponseMetastoreV1alpha({
  /// The relative resource name of the metastore service backup to restore from, in the following form:projects/{project_id}/locations/{location_id}/services/{service_id}/backups/{backup_id}.
  required final pulumi.Input<String> backup,

  /// Optional. A Cloud Storage URI specifying where the backup artifacts are stored, in the format gs:///.
  required final pulumi.Input<String> backupLocation,

  /// The restore details containing the revision of the service to be restored to, in format of JSON.
  required final pulumi.Input<String> details,

  /// The time when the restore ended.
  required final pulumi.Input<String> endTime,

  /// The time when the restore started.
  required final pulumi.Input<String> startTime,

  /// The current state of the restore.
  required final pulumi.Input<String> state,

  /// The type of restore.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': backup,
      'backupLocation': backupLocation,
      'details': details,
      'endTime': endTime,
      'startTime': startTime,
      'state': state,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeInput(map['backup'], pulumi.decodeString),
      backupLocation: pulumi.decodeInput(
        map['backupLocation'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
