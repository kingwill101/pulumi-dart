// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackupsBackupSummary({
  /// ARN of the backup.
  required final pulumi.Input<String> backupArn,

  /// Time at which the backup was created.
  required final pulumi.Input<String> backupCreationDateTime,

  /// Time at which the automatic on-demand backup created by DynamoDB will expire.
  required final pulumi.Input<String> backupExpiryDateTime,

  /// Name of the specified backup.
  required final pulumi.Input<String> backupName,

  /// Size of the backup in bytes.
  required final pulumi.Input<int> backupSizeBytes,

  /// Backup can be in one of the following states: `CREATING`, `DELETED`, `AVAILABLE`.
  required final pulumi.Input<String> backupStatus,

  /// Backup type. Valid values: `USER`, `SYSTEM`, `AWS_BACKUP`, `ALL`.
  required final pulumi.Input<String> backupType,

  /// ARN associated with the table.
  required final pulumi.Input<String> tableArn,

  /// Unique identifier for the table.
  required final pulumi.Input<String> tableId,

  /// Name of the table to list backups for.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupArn': backupArn,
      'backupCreationDateTime': backupCreationDateTime,
      'backupExpiryDateTime': backupExpiryDateTime,
      'backupName': backupName,
      'backupSizeBytes': backupSizeBytes,
      'backupStatus': backupStatus,
      'backupType': backupType,
      'tableArn': tableArn,
      'tableId': tableId,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupArn: pulumi.decodeInput(map['backupArn'], pulumi.decodeString),
      backupCreationDateTime: pulumi.decodeInput(
        map['backupCreationDateTime'],
        pulumi.decodeString,
      ),
      backupExpiryDateTime: pulumi.decodeInput(
        map['backupExpiryDateTime'],
        pulumi.decodeString,
      ),
      backupName: pulumi.decodeInput(map['backupName'], pulumi.decodeString),
      backupSizeBytes: pulumi.decodeInput(
        map['backupSizeBytes'],
        pulumi.decodeInt,
      ),
      backupStatus: pulumi.decodeInput(
        map['backupStatus'],
        pulumi.decodeString,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      tableArn: pulumi.decodeInput(map['tableArn'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
