// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_snapshot_policy_get_snapshot_policy_args_doc}
/// Arguments for getSnapshotPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_snapshot_policy_get_snapshot_policy_args_doc}
class const GetSnapshotPolicyArgs({
  /// The name of the NetApp account where the NetApp Snapshot Policy exists.
  required final pulumi.Input<String> accountName,

  /// The name of the NetApp Snapshot Policy.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the NetApp Snapshot Policy exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
