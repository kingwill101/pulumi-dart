// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_autonomous_database_backups_get_autonomous_database_backups_args_doc}
/// Arguments for getAutonomousDatabaseBackups.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_autonomous_database_backups_get_autonomous_database_backups_args_doc}
class const GetAutonomousDatabaseBackupsArgs({
  /// The azureId of the Autonomous Database for which the backups will be listed.
  required final pulumi.Input<String> autonomousDatabaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autonomousDatabaseId': autonomousDatabaseId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDatabaseId: pulumi.decodeInput(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
    );
  }
}
