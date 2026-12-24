// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_kubernetes_node_pool_snapshot_get_kubernetes_node_pool_snapshot_args_doc}
/// Arguments for getKubernetesNodePoolSnapshot.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_kubernetes_node_pool_snapshot_get_kubernetes_node_pool_snapshot_args_doc}
class const GetKubernetesNodePoolSnapshotArgs({
  /// The name of the Kubernetes Node Pool Snapshot.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Kubernetes Node Pool Snapshot exists.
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
