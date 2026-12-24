// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute node information related to a AmlCompute.
class const AmlComputeNodeInformationResponse({
  /// ID of the compute node.
  required final pulumi.Input<String> nodeId,

  /// State of the compute node. Values are idle, running, preparing, unusable, leaving and preempted.
  required final pulumi.Input<String> nodeState,

  /// SSH port number of the node.
  required final pulumi.Input<int> port,

  /// Private IP address of the compute node.
  required final pulumi.Input<String> privateIpAddress,

  /// Public IP address of the compute node.
  required final pulumi.Input<String> publicIpAddress,

  /// ID of the Experiment running on the node, if any else null.
  required final pulumi.Input<String> runId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeId': nodeId,
      'nodeState': nodeState,
      'port': port,
      'privateIpAddress': privateIpAddress,
      'publicIpAddress': publicIpAddress,
      'runId': runId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeId: pulumi.decodeInput(map['nodeId'], pulumi.decodeString),
      nodeState: pulumi.decodeInput(map['nodeState'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
    );
  }
}
