// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbformysql_long_running_backup_args_doc}
/// The set of arguments for LongRunningBackup.
/// {@endtemplate}
/// {@macro pulumi_dbformysql_long_running_backup_args_doc}
class const LongRunningBackupArgs({
  /// The name of the backup.
  final pulumi.Input<String?>? backupName,

  /// Backup name
  final pulumi.Input<String?>? backupNameV2,
  final pulumi.Input<dynamic>? backupType,

  /// Backup completed time (ISO8601 format).
  final pulumi.Input<String?>? completedTime,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Backup source
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupName': ?backupName,
      'backupNameV2': ?backupNameV2,
      'backupType': ?backupType,
      'completedTime': ?completedTime,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupName: pulumi.decodeOptionalInput(
        map['backupName'],
        pulumi.decodeString,
      ),
      backupNameV2: pulumi.decodeOptionalInput(
        map['backupNameV2'],
        pulumi.decodeString,
      ),
      backupType: pulumi.decodeOptionalInput(
        map['backupType'],
        (value) => value,
      ),
      completedTime: pulumi.decodeOptionalInput(
        map['completedTime'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
