// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_master_config_accelerator.dart';
import 'cluster_cluster_config_master_config_disk_config.dart';
import 'cluster_cluster_config_master_config_instance_flexibility_policy.dart';

class const ClusterClusterConfigMasterConfig({
  /// The Compute Engine accelerator (GPU) configuration for these instances. Can be specified multiple times.
  final pulumi.Input<List<ClusterClusterConfigMasterConfigAccelerator>?>?
  accelerators,

  /// Disk Config
  final pulumi.Input<ClusterClusterConfigMasterConfigDiskConfig?>? diskConfig,

  /// The URI for the image to use for this worker.  See [the guide](https://cloud.google.com/dataproc/docs/guides/dataproc-images)
  /// for more information.
  final pulumi.Input<String?>? imageUri,

  /// Instance flexibility Policy allowing a mixture of VM shapes.
  final pulumi.Input<
    ClusterClusterConfigMasterConfigInstanceFlexibilityPolicy?
  >?
  instanceFlexibilityPolicy,

  /// List of master instance names which
  /// have been assigned to the cluster.
  final pulumi.Input<List<String>?>? instanceNames,

  /// The name of a Google Compute Engine machine type
  /// to create for the master. If not specified, GCP will default to a predetermined
  /// computed value (currently `n1-standard-4`).
  final pulumi.Input<String?>? machineType,

  /// The name of a minimum generation of CPU family
  /// for the master. If not specified, GCP will default to a predetermined computed value
  /// for each zone. See [the guide](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform)
  /// for details about which CPU families are available (and defaulted) for each zone.
  final pulumi.Input<String?>? minCpuPlatform,

  /// Specifies the number of master nodes to create.
  /// If not specified, GCP will default to a predetermined computed value (currently 1).
  final pulumi.Input<int?>? numInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterConfigMasterConfigAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigMasterConfigAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigMasterConfigDiskConfig,
            Map<String, dynamic>
          >(diskConfig, (value) => value.toMap()),
      'imageUri': ?imageUri,
      'instanceFlexibilityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigMasterConfigInstanceFlexibilityPolicy,
            Map<String, dynamic>
          >(instanceFlexibilityPolicy, (value) => value.toMap()),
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
          ClusterClusterConfigMasterConfigAccelerator.fromMap,
        ),
      ),
      diskConfig: pulumi.decodeOptionalObjectInput(
        map['diskConfig'],
        ClusterClusterConfigMasterConfigDiskConfig.fromMap,
      ),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      instanceFlexibilityPolicy: pulumi.decodeOptionalObjectInput(
        map['instanceFlexibilityPolicy'],
        ClusterClusterConfigMasterConfigInstanceFlexibilityPolicy.fromMap,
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
