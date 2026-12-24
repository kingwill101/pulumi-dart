// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_update_run_args_doc}
/// Arguments for getUpdateRun.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_update_run_args_doc}
class const GetUpdateRunArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Update
  required final pulumi.Input<String> updateName,

  /// The name of the Update Run
  required final pulumi.Input<String> updateRunName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
      'updateName': updateName,
      'updateRunName': updateRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      updateName: pulumi.decodeInput(map['updateName'], pulumi.decodeString),
      updateRunName: pulumi.decodeInput(
        map['updateRunName'],
        pulumi.decodeString,
      ),
    );
  }
}
