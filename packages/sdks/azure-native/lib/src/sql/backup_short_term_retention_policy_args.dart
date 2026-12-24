// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_backup_short_term_retention_policy_args_doc}
/// The set of arguments for BackupShortTermRetentionPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_backup_short_term_retention_policy_args_doc}
class const BackupShortTermRetentionPolicyArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The differential backup interval in hours. This is how many interval hours between each differential backup will be supported. This is only applicable to live databases but not dropped databases.
  final pulumi.Input<int?>? diffBackupIntervalInHours,

  /// The policy name. Should always be "default".
  final pulumi.Input<String?>? policyName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The backup retention period in days. This is how many days Point-in-Time Restore will be supported.
  final pulumi.Input<int?>? retentionDays,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'diffBackupIntervalInHours': ?diffBackupIntervalInHours,
      'policyName': ?policyName,
      'resourceGroupName': resourceGroupName,
      'retentionDays': ?retentionDays,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      diffBackupIntervalInHours: pulumi.decodeOptionalInput(
        map['diffBackupIntervalInHours'],
        pulumi.decodeInt,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
