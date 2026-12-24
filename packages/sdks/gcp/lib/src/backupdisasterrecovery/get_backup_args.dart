// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backupdisasterrecovery_get_backup_get_backup_args_doc}
/// Arguments for getBackup.
/// {@endtemplate}
/// {@macro pulumi_backupdisasterrecovery_get_backup_get_backup_args_doc}
class const GetBackupArgs({
  /// The ID of the Backup Vault of the Data Source in which the Backup belongs.
  required final pulumi.Input<String> backupVaultId,

  /// The ID of the Data Source in which the Backup belongs.
  required final pulumi.Input<String> dataSourceId,

  /// The location in which the Backup belongs.
  required final pulumi.Input<String> location,

  /// The Google Cloud Project in which the Backup belongs.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultId': backupVaultId,
      'dataSourceId': dataSourceId,
      'location': location,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultId: pulumi.decodeInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      dataSourceId: pulumi.decodeInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
