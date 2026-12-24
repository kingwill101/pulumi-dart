// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabaseBackupsAutonomousDatabaseBackup({
  /// Indicates whether the backup is user-initiated or automatic.
  required final pulumi.Input<bool> automatic,

  /// The backup OCID.
  required final pulumi.Input<String> autonomousDatabaseBackupOcid,

  /// The OCID of the Autonomous Database OCID.
  required final pulumi.Input<String> autonomousDatabaseOcid,
  required final pulumi.Input<double> databaseBackupSizeInTbs,

  /// The Oracle Database version of the Autonomous Database at the time the backup was taken.
  required final pulumi.Input<String> databaseVersion,

  /// The user-friendly name of the backup.
  required final pulumi.Input<String> displayName,

  /// The ID of the Autonomous Database Backup.
  required final pulumi.Input<String> id,

  /// Information about the current lifecycle state of the backup.
  required final pulumi.Input<String> lifecycleDetails,

  /// The current state of the backup.
  required final pulumi.Input<String> lifecycleState,

  /// `- The Azure Region where the Autonomous Database Backup exists.
  required final pulumi.Input<String> location,

  /// The current provisioning state of the Autonomous Database Backup.
  required final pulumi.Input<String> provisioningState,

  /// Indicates whether the backup can be used to restore the Autonomous Database.
  required final pulumi.Input<bool> restorable,

  /// The retention period in days for the Autonomous Database Backup.
  required final pulumi.Input<int> retentionPeriodInDays,

  /// The date and time the backup will become unusable.
  required final pulumi.Input<String> timeAvailableTil,

  /// The date and time the backup was completed.
  required final pulumi.Input<String> timeEnded,

  /// The date and time the backup started.
  required final pulumi.Input<String> timeStarted,

  /// The type of backup.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic': automatic,
      'autonomousDatabaseBackupOcid': autonomousDatabaseBackupOcid,
      'autonomousDatabaseOcid': autonomousDatabaseOcid,
      'databaseBackupSizeInTbs': databaseBackupSizeInTbs,
      'databaseVersion': databaseVersion,
      'displayName': displayName,
      'id': id,
      'lifecycleDetails': lifecycleDetails,
      'lifecycleState': lifecycleState,
      'location': location,
      'provisioningState': provisioningState,
      'restorable': restorable,
      'retentionPeriodInDays': retentionPeriodInDays,
      'timeAvailableTil': timeAvailableTil,
      'timeEnded': timeEnded,
      'timeStarted': timeStarted,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeInput(map['automatic'], pulumi.decodeBool),
      autonomousDatabaseBackupOcid: pulumi.decodeInput(
        map['autonomousDatabaseBackupOcid'],
        pulumi.decodeString,
      ),
      autonomousDatabaseOcid: pulumi.decodeInput(
        map['autonomousDatabaseOcid'],
        pulumi.decodeString,
      ),
      databaseBackupSizeInTbs: pulumi.decodeInput(
        map['databaseBackupSizeInTbs'],
        pulumi.decodeNumber,
      ),
      databaseVersion: pulumi.decodeInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lifecycleDetails: pulumi.decodeInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      restorable: pulumi.decodeInput(map['restorable'], pulumi.decodeBool),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      timeAvailableTil: pulumi.decodeInput(
        map['timeAvailableTil'],
        pulumi.decodeString,
      ),
      timeEnded: pulumi.decodeInput(map['timeEnded'], pulumi.decodeString),
      timeStarted: pulumi.decodeInput(map['timeStarted'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
