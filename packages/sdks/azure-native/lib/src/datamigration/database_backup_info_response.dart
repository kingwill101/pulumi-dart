// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about backup files when existing backup mode is used.
class const DatabaseBackupInfoResponse({
  /// The list of backup files for the current database.
  required final pulumi.Input<List<String>> backupFiles,

  /// Date and time when the backup operation finished.
  required final pulumi.Input<String> backupFinishDate,

  /// Backup Type.
  required final pulumi.Input<String> backupType,

  /// Database name.
  required final pulumi.Input<String> databaseName,

  /// Number of files in the backup set.
  required final pulumi.Input<int> familyCount,

  /// Whether the backup set is compressed
  required final pulumi.Input<bool> isCompressed,

  /// Database was damaged when backed up, but the backup operation was requested to continue despite errors.
  required final pulumi.Input<bool> isDamaged,

  /// Position of current database backup in the file.
  required final pulumi.Input<int> position,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupFiles': backupFiles,
      'backupFinishDate': backupFinishDate,
      'backupType': backupType,
      'databaseName': databaseName,
      'familyCount': familyCount,
      'isCompressed': isCompressed,
      'isDamaged': isDamaged,
      'position': position,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupFiles: pulumi.decodeInput(
        map['backupFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupFinishDate: pulumi.decodeInput(
        map['backupFinishDate'],
        pulumi.decodeString,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      familyCount: pulumi.decodeInput(map['familyCount'], pulumi.decodeInt),
      isCompressed: pulumi.decodeInput(map['isCompressed'], pulumi.decodeBool),
      isDamaged: pulumi.decodeInput(map['isDamaged'], pulumi.decodeBool),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
    );
  }
}
