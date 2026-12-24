// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAutonomousDatabaseBackup.
class const GetAutonomousDatabaseBackupResult({
  final bool? automatic,

  /// The backup OCID.
  final String? autonomousDatabaseBackupOcid,
  final String? autonomousDatabaseId,

  /// The OCID of the Autonomous Database OCID.
  final String? autonomousDatabaseOcid,
  final double? databaseBackupSizeInTbs,
  final String? databaseVersion,

  /// The user-friendly name of the backup.
  final String? displayName,

  /// The ID of the Autonomous Database Backup.
  final String? id,

  /// Information about the current lifecycle state of the backup.
  final String? lifecycleDetails,

  /// The current state of the backup.
  final String? lifecycleState,

  /// `- The Azure Region where the Autonomous Database Backup exists.
  final String? location,
  final String? name,

  /// The current provisioning state of the Autonomous Database Backup.
  final String? provisioningState,
  final bool? restorable,

  /// The retention period in days for the Autonomous Database Backup.
  final int? retentionPeriodInDays,

  /// The date and time the backup will become unusable.
  final String? timeAvailableTil,

  /// The date and time the backup was completed.
  final String? timeEnded,

  /// The date and time the backup started.
  final String? timeStarted,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic': ?automatic,
      'autonomousDatabaseBackupOcid': ?autonomousDatabaseBackupOcid,
      'autonomousDatabaseId': ?autonomousDatabaseId,
      'autonomousDatabaseOcid': ?autonomousDatabaseOcid,
      'databaseBackupSizeInTbs': ?databaseBackupSizeInTbs,
      'databaseVersion': ?databaseVersion,
      'displayName': ?displayName,
      'id': ?id,
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'restorable': ?restorable,
      'retentionPeriodInDays': ?retentionPeriodInDays,
      'timeAvailableTil': ?timeAvailableTil,
      'timeEnded': ?timeEnded,
      'timeStarted': ?timeStarted,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeOptional(map['automatic'], pulumi.decodeBool),
      autonomousDatabaseBackupOcid: pulumi.decodeOptional(
        map['autonomousDatabaseBackupOcid'],
        pulumi.decodeString,
      ),
      autonomousDatabaseId: pulumi.decodeOptional(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
      autonomousDatabaseOcid: pulumi.decodeOptional(
        map['autonomousDatabaseOcid'],
        pulumi.decodeString,
      ),
      databaseBackupSizeInTbs: pulumi.decodeOptional(
        map['databaseBackupSizeInTbs'],
        pulumi.decodeNumber,
      ),
      databaseVersion: pulumi.decodeOptional(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifecycleDetails: pulumi.decodeOptional(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      restorable: pulumi.decodeOptional(map['restorable'], pulumi.decodeBool),
      retentionPeriodInDays: pulumi.decodeOptional(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      timeAvailableTil: pulumi.decodeOptional(
        map['timeAvailableTil'],
        pulumi.decodeString,
      ),
      timeEnded: pulumi.decodeOptional(map['timeEnded'], pulumi.decodeString),
      timeStarted: pulumi.decodeOptional(
        map['timeStarted'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
