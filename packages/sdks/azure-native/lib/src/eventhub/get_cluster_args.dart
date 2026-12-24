// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_cluster_args_doc}
/// Arguments for getCluster.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_cluster_args_doc}
class const GetClusterArgs({
  /// The name of the Event Hubs Cluster.
  required final pulumi.Input<String> clusterName,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
