// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_backup.dart';

/// Result data returned by getBackup.
class const GetBackupResult({
  /// Name of the Backup Vault associated with Backup.
  final String? backupVaultId,

  /// List of all backups under data source. Structure is defined below.
  final List<GetBackupBackup>? backups,

  /// The time when the backup was created.
  final String? createTime,

  /// Name of the Data Source associated with Backup.
  final String? dataSourceId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Location of the resource.
  final String? location,

  /// Name of the resource.
  final String? name,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultId': ?backupVaultId,
      'backups': ?switch (backups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBackupBackup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'dataSourceId': ?dataSourceId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultId: pulumi.decodeOptional(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      backups: pulumi.decodeOptional(
        map['backups'],
        (value) => pulumi.decodeObjectList(value, GetBackupBackup.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataSourceId: pulumi.decodeOptional(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
