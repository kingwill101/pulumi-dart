// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_get_hyperv_cluster_controller_cluster_args_doc}
/// Arguments for getHypervClusterControllerCluster.
/// {@endtemplate}
/// {@macro pulumi_offazure_get_hyperv_cluster_controller_cluster_args_doc}
class const GetHypervClusterControllerClusterArgs({
  /// Cluster ARM name
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
