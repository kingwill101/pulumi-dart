// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracledatabase_get_cloud_vm_cluster_get_cloud_vm_cluster_args_doc}
/// Arguments for getCloudVmCluster.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_get_cloud_vm_cluster_get_cloud_vm_cluster_args_doc}
class const GetCloudVmClusterArgs({
  /// The ID of the VM Cluster.
  required final pulumi.Input<String> cloudVmClusterId,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudVmClusterId': cloudVmClusterId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudVmClusterId: pulumi.decodeInput(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
