// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_autonomous_database_clone_from_backup_get_autonomous_database_clone_from_backup_args_doc}
/// Arguments for getAutonomousDatabaseCloneFromBackup.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_autonomous_database_clone_from_backup_get_autonomous_database_clone_from_backup_args_doc}
class const GetAutonomousDatabaseCloneFromBackupArgs({
  /// The name of this autonomous database clone from backup.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Autonomous Database Clone exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
