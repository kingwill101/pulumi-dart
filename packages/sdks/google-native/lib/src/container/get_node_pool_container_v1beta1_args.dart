// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_container_v1beta1_get_node_pool_container_v1beta1_args_doc}
/// Arguments for getNodePool.
/// {@endtemplate}
/// {@macro pulumi_container_v1beta1_get_node_pool_container_v1beta1_args_doc}
class const GetNodePoolContainerV1beta1Args({
  required final pulumi.Input<String> clusterId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> nodePoolId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> projectId,
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'location': location,
      'nodePoolId': nodePoolId,
      'project': ?project,
      'projectId': projectId,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      nodePoolId: pulumi.decodeInput(map['nodePoolId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
