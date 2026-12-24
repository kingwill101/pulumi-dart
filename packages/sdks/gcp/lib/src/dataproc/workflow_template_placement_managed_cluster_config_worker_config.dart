// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_worker_config_accelerator.dart';
import 'workflow_template_placement_managed_cluster_config_worker_config_disk_config.dart';
import 'workflow_template_placement_managed_cluster_config_worker_config_instance_flexibility_policy.dart';
import 'workflow_template_placement_managed_cluster_config_worker_config_managed_group_config.dart';

class const WorkflowTemplatePlacementManagedClusterConfigWorkerConfig({
  /// The Compute Engine accelerator configuration for these instances. Structure is documented below.
  final pulumi.Input<
    List<WorkflowTemplatePlacementManagedClusterConfigWorkerConfigAccelerator>?
  >?
  accelerators,

  /// Disk option config settings. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigWorkerConfigDiskConfig?
  >?
  diskConfig,

  /// The Compute Engine image resource used for cluster instances.
  final pulumi.Input<String?>? image,

  /// Instance flexibility Policy allowing a mixture of VM shapes. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigWorkerConfigInstanceFlexibilityPolicy?
  >?
  instanceFlexibilityPolicy,

  /// Output only. The list of instance names.
  final pulumi.Input<List<String>?>? instanceNames,

  /// Output only. Specifies that this instance group contains preemptible instances.
  final pulumi.Input<bool?>? isPreemptible,

  /// The Compute Engine machine type used for cluster instances.
  final pulumi.Input<String?>? machineType,

  /// Output only. The config for Compute Engine Instance Group Manager that manages this group.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigWorkerConfigManagedGroupConfig
    >?
  >?
  managedGroupConfigs,

  /// The minimum CPU platform and architecture for the cluster.
  final pulumi.Input<String?>? minCpuPlatform,

  /// The number of worker instances in the cluster.
  final pulumi.Input<int?>? numInstances,

  /// Optional. Specifies the preemptibility of the instance group. The default value for master and worker groups is `NON_PREEMPTIBLE`. This default cannot be changed. The default value for secondary instances is `PREEMPTIBLE`. Possible values: PREEMPTIBILITY_UNSPECIFIED, NON_PREEMPTIBLE, PREEMPTIBLE
  final pulumi.Input<String?>? preemptibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigWorkerConfigAccelerator
            >,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigWorkerConfigAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigWorkerConfigDiskConfig,
            Map<String, dynamic>
          >(diskConfig, (value) => value.toMap()),
      'image': ?image,
      'instanceFlexibilityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigWorkerConfigInstanceFlexibilityPolicy,
            Map<String, dynamic>
          >(instanceFlexibilityPolicy, (value) => value.toMap()),
      'instanceNames': ?instanceNames,
      'isPreemptible': ?isPreemptible,
      'machineType': ?machineType,
      'managedGroupConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigWorkerConfigManagedGroupConfig
            >,
            List<Map<String, dynamic>>
          >(
            managedGroupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigWorkerConfigManagedGroupConfig,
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
          WorkflowTemplatePlacementManagedClusterConfigWorkerConfigAccelerator
              .fromMap,
        ),
      ),
      diskConfig: pulumi.decodeOptionalObjectInput(
        map['diskConfig'],
        WorkflowTemplatePlacementManagedClusterConfigWorkerConfigDiskConfig
            .fromMap,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      instanceFlexibilityPolicy: pulumi.decodeOptionalObjectInput(
        map['instanceFlexibilityPolicy'],
        WorkflowTemplatePlacementManagedClusterConfigWorkerConfigInstanceFlexibilityPolicy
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
          WorkflowTemplatePlacementManagedClusterConfigWorkerConfigManagedGroupConfig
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
