// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_autonomous_database_backup_get_autonomous_database_backup_args_doc}
/// Arguments for getAutonomousDatabaseBackup.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_autonomous_database_backup_get_autonomous_database_backup_args_doc}
class const GetAutonomousDatabaseBackupArgs({
  /// The azureId of the Autonomous Database for we will be listing the backups.
  required final pulumi.Input<String> autonomousDatabaseId,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousDatabaseId': autonomousDatabaseId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDatabaseId: pulumi.decodeInput(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
