// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message describing a BackupSource.
class const BackupSourceResponseAlloydbV1alpha({
  /// The name of the backup resource with the format: * projects/{project}/locations/{region}/backups/{backup_id}
  required final pulumi.Input<String> backupName,

  /// The system-generated UID of the backup which was used to create this resource. The UID is generated when the backup is created, and it is retained until the backup is deleted.
  required final pulumi.Input<String> backupUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backupName': backupName, 'backupUid': backupUid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupName: pulumi.decodeInput(map['backupName'], pulumi.decodeString),
      backupUid: pulumi.decodeInput(map['backupUid'], pulumi.decodeString),
    );
  }
}
