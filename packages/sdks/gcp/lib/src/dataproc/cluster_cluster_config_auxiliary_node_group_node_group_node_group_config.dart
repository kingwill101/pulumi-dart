// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_auxiliary_node_group_node_group_node_group_config_accelerator.dart';
import 'cluster_cluster_config_auxiliary_node_group_node_group_node_group_config_disk_config.dart';

class const ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfig({
  /// The Compute Engine accelerator (GPU) configuration for these instances. Can be specified
  /// multiple times.
  final pulumi.Input<
    List<
      ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigAccelerator
    >?
  >?
  accelerators,

  /// Disk Config
  final pulumi.Input<
    ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigDiskConfig?
  >?
  diskConfig,

  /// List of auxiliary node group instance names which have been assigned to the cluster.
  final pulumi.Input<List<String>?>? instanceNames,

  /// The name of a Google Compute Engine machine type
  /// to create for the node group. If not specified, GCP will default to a predetermined
  /// computed value (currently `n1-standard-4`).
  final pulumi.Input<String?>? machineType,

  /// The name of a minimum generation of CPU family
  /// for the node group. If not specified, GCP will default to a predetermined computed value
  /// for each zone. See [the guide](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform)
  /// for details about which CPU families are available (and defaulted) for each zone.
  final pulumi.Input<String?>? minCpuPlatform,

  /// Specifies the number of master nodes to create.
  /// Please set a number greater than 0. Node Group must have at least 1 instance.
  final pulumi.Input<int?>? numInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigAccelerator
            >,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigDiskConfig,
            Map<String, dynamic>
          >(diskConfig, (value) => value.toMap()),
      'instanceNames': ?instanceNames,
      'machineType': ?machineType,
      'minCpuPlatform': ?minCpuPlatform,
      'numInstances': ?numInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigAccelerator
              .fromMap,
        ),
      ),
      diskConfig: pulumi.decodeOptionalObjectInput(
        map['diskConfig'],
        ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigDiskConfig
            .fromMap,
      ),
      instanceNames: pulumi.decodeOptionalInput(
        map['instanceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      numInstances: pulumi.decodeOptionalInput(
        map['numInstances'],
        pulumi.decodeInt,
      ),
    );
  }
}
