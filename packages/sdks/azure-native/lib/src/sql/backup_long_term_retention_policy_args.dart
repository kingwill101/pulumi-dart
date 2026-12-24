// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_backup_long_term_retention_policy_args_doc}
/// The set of arguments for BackupLongTermRetentionPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_backup_long_term_retention_policy_args_doc}
class const BackupLongTermRetentionPolicyArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The monthly retention policy for an LTR backup in an ISO 8601 format.
  final pulumi.Input<String?>? monthlyRetention,

  /// The policy name. Should always be Default.
  final pulumi.Input<String?>? policyName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The week of year to take the yearly backup in an ISO 8601 format.
  final pulumi.Input<int?>? weekOfYear,

  /// The weekly retention policy for an LTR backup in an ISO 8601 format.
  final pulumi.Input<String?>? weeklyRetention,

  /// The yearly retention policy for an LTR backup in an ISO 8601 format.
  final pulumi.Input<String?>? yearlyRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'monthlyRetention': ?monthlyRetention,
      'policyName': ?policyName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'weekOfYear': ?weekOfYear,
      'weeklyRetention': ?weeklyRetention,
      'yearlyRetention': ?yearlyRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      monthlyRetention: pulumi.decodeOptionalInput(
        map['monthlyRetention'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      weekOfYear: pulumi.decodeOptionalInput(
        map['weekOfYear'],
        pulumi.decodeInt,
      ),
      weeklyRetention: pulumi.decodeOptionalInput(
        map['weeklyRetention'],
        pulumi.decodeString,
      ),
      yearlyRetention: pulumi.decodeOptionalInput(
        map['yearlyRetention'],
        pulumi.decodeString,
      ),
    );
  }
}
