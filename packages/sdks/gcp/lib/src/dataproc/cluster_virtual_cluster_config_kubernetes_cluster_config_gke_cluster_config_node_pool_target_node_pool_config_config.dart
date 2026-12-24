// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigConfig({
  /// The number of local SSD disks to attach to the node,
  /// which is limited by the maximum number of disks allowable per zone.
  final pulumi.Input<int?>? localSsdCount,

  /// The name of a Compute Engine machine type.
  final pulumi.Input<String?>? machineType,

  /// Minimum CPU platform to be used by this instance.
  /// The instance may be scheduled on the specified or a newer CPU platform.
  /// Specify the friendly names of CPU platforms, such as "Intel Haswell" or "Intel Sandy Bridge".
  final pulumi.Input<String?>? minCpuPlatform,

  /// Whether the nodes are created as preemptible VM instances.
  /// Preemptible nodes cannot be used in a node pool with the CONTROLLER role or in the DEFAULT node pool if the
  /// CONTROLLER role is not assigned (the DEFAULT node pool will assume the CONTROLLER role).
  final pulumi.Input<bool?>? preemptible,

  /// Spot flag for enabling Spot VM, which is a rebrand of the existing preemptible flag.
  final pulumi.Input<bool?>? spot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localSsdCount': ?localSsdCount,
      'machineType': ?machineType,
      'minCpuPlatform': ?minCpuPlatform,
      'preemptible': ?preemptible,
      'spot': ?spot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localSsdCount: pulumi.decodeOptionalInput(
        map['localSsdCount'],
        pulumi.decodeInt,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      spot: pulumi.decodeOptionalInput(map['spot'], pulumi.decodeBool),
    );
  }
}
