// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_instance_flexibility_policy_instance_selection_list_disk_config_attached_disk_config.dart';

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfig({
  /// Optional. Attached disk configuration. Structure is documented below.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig
    >?
  >?
  attachedDiskConfigs,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle. Values must be greater than or equal to 3000. Supported only if `bootDiskType` is `hyperdisk-balanced`.
  final pulumi.Input<int?>? bootDiskProvisionedIops,

  /// Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle. Values must be greater than or equal to 140. Supported only if `bootDiskType` is `hyperdisk-balanced`.
  final pulumi.Input<int?>? bootDiskProvisionedThroughput,

  /// Size in GB of the boot disk (default is 500GB).
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// Type of the boot disk (default is "pd-standard"). Valid values: "pd-ssd" (Persistent Disk Solid State Drive), "pd-standard" (Persistent Disk Hard Disk Drive), or "hyperdisk-balanced".
  final pulumi.Input<String?>? bootDiskType,

  /// Interface type of local SSDs (default is "scsi"). Valid values: "scsi" (Small Computer System Interface), "nvme" (Non-Volatile Memory Express).
  final pulumi.Input<String?>? localSsdInterface,

  /// Number of attached SSDs, from 0 to 8 (default is 0). If SSDs are not attached, the boot disk is used to store runtime logs and (https://hadoop.apache.org/docs/r1.2.1/hdfs_user_guide.html) data. If one or more SSDs are attached, this runtime bulk data is spread across them, and the boot disk contains only basic config and installed binaries.
  final pulumi.Input<int?>? numLocalSsds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDiskConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig
            >,
            List<Map<String, dynamic>>
          >(
            attachedDiskConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDiskProvisionedIops': ?bootDiskProvisionedIops,
      'bootDiskProvisionedThroughput': ?bootDiskProvisionedThroughput,
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'bootDiskType': ?bootDiskType,
      'localSsdInterface': ?localSsdInterface,
      'numLocalSsds': ?numLocalSsds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDiskConfigs: pulumi.decodeOptionalInput(
        map['attachedDiskConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig
              .fromMap,
        ),
      ),
      bootDiskProvisionedIops: pulumi.decodeOptionalInput(
        map['bootDiskProvisionedIops'],
        pulumi.decodeInt,
      ),
      bootDiskProvisionedThroughput: pulumi.decodeOptionalInput(
        map['bootDiskProvisionedThroughput'],
        pulumi.decodeInt,
      ),
      bootDiskSizeGb: pulumi.decodeOptionalInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      bootDiskType: pulumi.decodeOptionalInput(
        map['bootDiskType'],
        pulumi.decodeString,
      ),
      localSsdInterface: pulumi.decodeOptionalInput(
        map['localSsdInterface'],
        pulumi.decodeString,
      ),
      numLocalSsds: pulumi.decodeOptionalInput(
        map['numLocalSsds'],
        pulumi.decodeInt,
      ),
    );
  }
}
