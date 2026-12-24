// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_node_pool_accelerator_config.dart';

/// Parameters that describe cluster nodes.
class const GkeNodeConfig({
  /// Optional. A list of hardware accelerators (https://cloud.google.com/compute/docs/gpus) to attach to each node.
  final pulumi.Input<List<GkeNodePoolAcceleratorConfig>?>? accelerators,

  /// Optional. The Customer Managed Encryption Key (CMEK) (https://cloud.google.com/kubernetes-engine/docs/how-to/using-cmek) used to encrypt the boot disk attached to each node in the node pool. Specify the key using the following format: projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}
  final pulumi.Input<String?>? bootDiskKmsKey,

  /// Optional. The number of local SSD disks to attach to the node, which is limited by the maximum number of disks allowable per zone (see Adding Local SSDs (https://cloud.google.com/compute/docs/disks/local-ssd)).
  final pulumi.Input<int?>? localSsdCount,

  /// Optional. The name of a Compute Engine machine type (https://cloud.google.com/compute/docs/machine-types).
  final pulumi.Input<String?>? machineType,

  /// Optional. Minimum CPU platform (https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform) to be used by this instance. The instance may be scheduled on the specified or a newer CPU platform. Specify the friendly names of CPU platforms, such as "Intel Haswell"` or Intel Sandy Bridge".
  final pulumi.Input<String?>? minCpuPlatform,

  /// Optional. Whether the nodes are created as legacy preemptible VM instances (https://cloud.google.com/compute/docs/instances/preemptible). Also see Spot VMs, preemptible VM instances without a maximum lifetime. Legacy and Spot preemptible nodes cannot be used in a node pool with the CONTROLLER role or in the DEFAULT node pool if the CONTROLLER role is not assigned (the DEFAULT node pool will assume the CONTROLLER role).
  final pulumi.Input<bool?>? preemptible,

  /// Optional. Whether the nodes are created as Spot VM instances (https://cloud.google.com/compute/docs/instances/spot). Spot VMs are the latest update to legacy preemptible VMs. Spot VMs do not have a maximum lifetime. Legacy and Spot preemptible nodes cannot be used in a node pool with the CONTROLLER role or in the DEFAULT node pool if the CONTROLLER role is not assigned (the DEFAULT node pool will assume the CONTROLLER role).
  final pulumi.Input<bool?>? spot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<GkeNodePoolAcceleratorConfig>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  GkeNodePoolAcceleratorConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDiskKmsKey': ?bootDiskKmsKey,
      'localSsdCount': ?localSsdCount,
      'machineType': ?machineType,
      'minCpuPlatform': ?minCpuPlatform,
      'preemptible': ?preemptible,
      'spot': ?spot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GkeNodePoolAcceleratorConfig.fromMap,
        ),
      ),
      bootDiskKmsKey: pulumi.decodeOptionalInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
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
