// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_master_config_accelerator.dart';
import 'workflow_template_placement_managed_cluster_config_master_config_disk_config.dart';
import 'workflow_template_placement_managed_cluster_config_master_config_instance_flexibility_policy.dart';
import 'workflow_template_placement_managed_cluster_config_master_config_managed_group_config.dart';

class const WorkflowTemplatePlacementManagedClusterConfigMasterConfig({
  /// The Compute Engine accelerator configuration for these instances. Structure is documented below.
  final pulumi.Input<
    List<WorkflowTemplatePlacementManagedClusterConfigMasterConfigAccelerator>?
  >?
  accelerators,

  /// Disk option config settings. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigMasterConfigDiskConfig?
  >?
  diskConfig,

  /// The Compute Engine image resource used for cluster instances. The URI can represent an image or image family. Image examples: * `https://www.googleapis.com/compute/beta/projects/` If the URI is unspecified, it will be inferred from `SoftwareConfig.image_version` or the system default.
  final pulumi.Input<String?>? image,

  /// Instance flexibility Policy allowing a mixture of VM shapes and provisioning models. Supported on `masterConfig`, `workerConfig`, and `secondaryWorkerConfig` (provisioning models are supported exclusively on `secondaryWorkerConfig`). Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicy?
  >?
  instanceFlexibilityPolicy,

  /// Output only. The list of instance names. Dataproc derives the names from `clusterName`, `numInstances`, and the instance group.
  final pulumi.Input<List<String>?>? instanceNames,

  /// Output only. Specifies that this instance group contains preemptible instances.
  final pulumi.Input<bool?>? isPreemptible,

  /// The Compute Engine machine type used for cluster instances. A full URL, partial URI, or short name are valid. Examples: * `https://www.googleapis.com/compute/v1/projects/(https://docs.cloud.google.com/dataproc/docs/concepts/configuring-clusters/auto-zone#using_auto_zone_placement) feature, you must use the short name of the machine type resource, for example, `n1-standard-2`.
  final pulumi.Input<String?>? machineType,

  /// Output only. The config for Compute Engine Instance Group Manager that manages this group. This is only used for preemptible instance groups.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigMasterConfigManagedGroupConfig
    >?
  >?
  managedGroupConfigs,

  /// Specifies the minimum cpu platform for the Instance Group. See [Minimum CPU platform](https://docs.cloud.google.com/dataproc/docs/concepts/compute/dataproc-min-cpu).
  final pulumi.Input<String?>? minCpuPlatform,

  /// The number of VM instances in the instance group. For master instance groups, must be set to 1.
  final pulumi.Input<int?>? numInstances,

  /// Specifies the preemptibility of the instance group. The default value for master and worker groups is `NON_PREEMPTIBLE`. This default cannot be changed. The default value for secondary instances is `PREEMPTIBLE`. Possible values: PREEMPTIBILITY_UNSPECIFIED, NON_PREEMPTIBLE, PREEMPTIBLE
  final pulumi.Input<String?>? preemptibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigMasterConfigAccelerator
            >,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigMasterConfigAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigMasterConfigDiskConfig,
            Map<String, dynamic>
          >(diskConfig, (value) => value.toMap()),
      'image': ?image,
      'instanceFlexibilityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicy,
            Map<String, dynamic>
          >(instanceFlexibilityPolicy, (value) => value.toMap()),
      'instanceNames': ?instanceNames,
      'isPreemptible': ?isPreemptible,
      'machineType': ?machineType,
      'managedGroupConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigMasterConfigManagedGroupConfig
            >,
            List<Map<String, dynamic>>
          >(
            managedGroupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigMasterConfigManagedGroupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minCpuPlatform': ?minCpuPlatform,
      'numInstances': ?numInstances,
      'preemptibility': ?preemptibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigMasterConfigAccelerator
              .fromMap,
        ),
      ),
      diskConfig: pulumi.decodeOptionalObjectInput(
        map['diskConfig'],
        WorkflowTemplatePlacementManagedClusterConfigMasterConfigDiskConfig
            .fromMap,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      instanceFlexibilityPolicy: pulumi.decodeOptionalObjectInput(
        map['instanceFlexibilityPolicy'],
        WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicy
            .fromMap,
      ),
      instanceNames: pulumi.decodeOptionalInput(
        map['instanceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isPreemptible: pulumi.decodeOptionalInput(
        map['isPreemptible'],
        pulumi.decodeBool,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      managedGroupConfigs: pulumi.decodeOptionalInput(
        map['managedGroupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigMasterConfigManagedGroupConfig
              .fromMap,
        ),
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      numInstances: pulumi.decodeOptionalInput(
        map['numInstances'],
        pulumi.decodeInt,
      ),
      preemptibility: pulumi.decodeOptionalInput(
        map['preemptibility'],
        pulumi.decodeString,
      ),
    );
  }
}
