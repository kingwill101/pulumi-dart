// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_elastic_backup_policy_args_doc}
/// Arguments for getElasticBackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_elastic_backup_policy_args_doc}
class const GetElasticBackupPolicyArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The name of the ElasticBackupPolicy
  required final pulumi.Input<String> backupPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'backupPolicyName': backupPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      backupPolicyName: pulumi.decodeInput(
        map['backupPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
