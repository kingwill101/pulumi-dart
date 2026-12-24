// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_extended_database_blob_auditing_policy_args_doc}
/// Arguments for getExtendedDatabaseBlobAuditingPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_get_extended_database_blob_auditing_policy_args_doc}
class const GetExtendedDatabaseBlobAuditingPolicyArgs({
  /// The name of the blob auditing policy.
  required final pulumi.Input<String> blobAuditingPolicyName,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobAuditingPolicyName': blobAuditingPolicyName,
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobAuditingPolicyName: pulumi.decodeInput(
        map['blobAuditingPolicyName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
