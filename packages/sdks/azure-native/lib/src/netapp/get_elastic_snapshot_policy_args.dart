// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_elastic_snapshot_policy_args_doc}
/// Arguments for getElasticSnapshotPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_elastic_snapshot_policy_args_doc}
class const GetElasticSnapshotPolicyArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the ElasticSnapshotPolicy
  required final pulumi.Input<String> snapshotPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'snapshotPolicyName': snapshotPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      snapshotPolicyName: pulumi.decodeInput(
        map['snapshotPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
