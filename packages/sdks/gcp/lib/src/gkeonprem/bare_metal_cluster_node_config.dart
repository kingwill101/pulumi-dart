// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalClusterNodeConfig({
  /// The available runtimes that can be used to run containers in a Bare Metal User Cluster.
  /// Possible values are: `CONTAINER_RUNTIME_UNSPECIFIED`, `DOCKER`, `CONTAINERD`.
  final pulumi.Input<String?>? containerRuntime,

  /// The maximum number of pods a node can run. The size of the CIDR range
  /// assigned to the node will be derived from this parameter.
  final pulumi.Input<int?>? maxPodsPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRuntime': ?containerRuntime,
      'maxPodsPerNode': ?maxPodsPerNode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRuntime: pulumi.decodeOptionalInput(
        map['containerRuntime'],
        pulumi.decodeString,
      ),
      maxPodsPerNode: pulumi.decodeOptionalInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
    );
  }
}
