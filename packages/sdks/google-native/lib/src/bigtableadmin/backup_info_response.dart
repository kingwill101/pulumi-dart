// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a backup.
class const BackupInfoResponse({
  /// Name of the backup.
  required final pulumi.Input<String> backup,

  /// This time that the backup was finished. Row data in the backup will be no newer than this timestamp.
  required final pulumi.Input<String> endTime,

  /// Name of the backup from which this backup was copied. If a backup is not created by copying a backup, this field will be empty. Values are of the form: projects//instances//backups/.
  required final pulumi.Input<String> sourceBackup,

  /// Name of the table the backup was created from.
  required final pulumi.Input<String> sourceTable,

  /// The time that the backup was started. Row data in the backup will be no older than this timestamp.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': backup,
      'endTime': endTime,
      'sourceBackup': sourceBackup,
      'sourceTable': sourceTable,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeInput(map['backup'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      sourceBackup: pulumi.decodeInput(
        map['sourceBackup'],
        pulumi.decodeString,
      ),
      sourceTable: pulumi.decodeInput(map['sourceTable'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
