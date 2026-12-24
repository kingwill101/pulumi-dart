// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_accelerator.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_disk_config.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_instance_flexibility_policy.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_managed_group_config.dart';

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfig({
  /// The Compute Engine accelerator configuration for these instances. Structure is documented below.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigAccelerator
    >?
  >?
  accelerators,

  /// Disk option config settings. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigDiskConfig?
  >?
  diskConfig,

  /// The Compute Engine image resource used for cluster instances.
  final pulumi.Input<String?>? image,

  /// Instance flexibility Policy allowing a mixture of VM shapes and provisioning models. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicy?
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
      WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigManagedGroupConfig
    >?
  >?
  managedGroupConfigs,

  /// The minimum CPU platform and architecture for the cluster.
  final pulumi.Input<String?>? minCpuPlatform,

  /// The number of worker instances in the cluster.
  final pulumi.Input<int?>? numInstances,

  /// Specifies the preemptibility of the secondary worker group.
  final pulumi.Input<String?>? preemptibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigAccelerator
            >,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigDiskConfig,
            Map<String, dynamic>
          >(diskConfig, (value) => value.toMap()),
      'image': ?image,
      'instanceFlexibilityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicy,
            Map<String, dynamic>
          >(instanceFlexibilityPolicy, (value) => value.toMap()),
      'instanceNames': ?instanceNames,
      'isPreemptible': ?isPreemptible,
      'machineType': ?machineType,
      'managedGroupConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigManagedGroupConfig
            >,
            List<Map<String, dynamic>>
          >(
            managedGroupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigManagedGroupConfig,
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
          WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigAccelerator
              .fromMap,
        ),
      ),
      diskConfig: pulumi.decodeOptionalObjectInput(
        map['diskConfig'],
        WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigDiskConfig
            .fromMap,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      instanceFlexibilityPolicy: pulumi.decodeOptionalObjectInput(
        map['instanceFlexibilityPolicy'],
        WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicy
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
          WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigManagedGroupConfig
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
