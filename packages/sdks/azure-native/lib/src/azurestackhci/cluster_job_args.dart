// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_cluster_job_args_doc}
/// The set of arguments for ClusterJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_cluster_job_args_doc}
class const ClusterJobArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Name of ClusterJob
  final pulumi.Input<String?>? jobsName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'jobsName': ?jobsName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      jobsName: pulumi.decodeOptionalInput(
        map['jobsName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
