// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_worker_config_instance_flexibility_policy_instance_selection_list_disk_config_attached_disk_config.dart';

class const ClusterClusterConfigWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfig({
  /// Attached disk configuration.
  final pulumi.Input<
    List<
      ClusterClusterConfigWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig
    >?
  >?
  attachedDiskConfigs,

  /// Indicates how many IOPS to provision for the disk.
  final pulumi.Input<int?>? bootDiskProvisionedIops,

  /// Indicates how much throughput to provision for the disk.
  final pulumi.Input<int?>? bootDiskProvisionedThroughput,

  /// Size of the primary disk attached to each node, specified in GB. The smallest allowed disk size is 10GB.
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// The disk type of the primary disk attached to each node. Such as "pd-ssd" or "pd-standard".
  final pulumi.Input<String?>? bootDiskType,

  /// Interface type of local SSDs (no Local SSDs or NVMe).
  final pulumi.Input<String?>? localSsdInterface,

  /// The amount of local SSD disks that will be attached to each cluster node. Defaults to 0.
  final pulumi.Input<int?>? numLocalSsds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDiskConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterClusterConfigWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig
            >,
            List<Map<String, dynamic>>
          >(
            attachedDiskConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig,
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
          ClusterClusterConfigWorkerConfigInstanceFlexibilityPolicyInstanceSelectionListDiskConfigAttachedDiskConfig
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
