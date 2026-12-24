// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_cluster_job_args_doc}
/// Arguments for getClusterJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_cluster_job_args_doc}
class const GetClusterJobArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Name of ClusterJob
  required final pulumi.Input<String> jobsName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'jobsName': jobsName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      jobsName: pulumi.decodeInput(map['jobsName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
