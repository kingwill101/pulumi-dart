// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_database_threat_detection_policy_args_doc}
/// Arguments for getDatabaseThreatDetectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_get_database_threat_detection_policy_args_doc}
class const GetDatabaseThreatDetectionPolicyArgs({
  /// The name of the database for which database Threat Detection policy is defined.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the security alert policy.
  required final pulumi.Input<String> securityAlertPolicyName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'securityAlertPolicyName': securityAlertPolicyName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityAlertPolicyName: pulumi.decodeInput(
        map['securityAlertPolicyName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
