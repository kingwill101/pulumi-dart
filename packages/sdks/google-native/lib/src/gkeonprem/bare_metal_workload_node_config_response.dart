// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the workload node configurations.
class const BareMetalWorkloadNodeConfigResponse({
  /// Specifies which container runtime will be used.
  required final pulumi.Input<String> containerRuntime,

  /// The maximum number of pods a node can run. The size of the CIDR range assigned to the node will be derived from this parameter.
  required final pulumi.Input<String> maxPodsPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRuntime': containerRuntime,
      'maxPodsPerNode': maxPodsPerNode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRuntime: pulumi.decodeInput(
        map['containerRuntime'],
        pulumi.decodeString,
      ),
      maxPodsPerNode: pulumi.decodeInput(
        map['maxPodsPerNode'],
        pulumi.decodeString,
      ),
    );
  }
}
