// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_master_config_disk_config_attached_disk_config.dart';

class const ClusterClusterConfigMasterConfigDiskConfig({
  /// Optional. Attached disk configuration.
  final pulumi.Input<
    List<ClusterClusterConfigMasterConfigDiskConfigAttachedDiskConfig>?
  >?
  attachedDiskConfigs,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle.
  final pulumi.Input<int?>? bootDiskProvisionedIops,

  /// Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle.
  final pulumi.Input<int?>? bootDiskProvisionedThroughput,

  /// Size of the primary disk attached to each node, specified
  /// in GB. The primary disk contains the boot volume and system libraries, and the
  /// smallest allowed disk size is 10GB. GCP will default to a predetermined
  /// computed value if not set (currently 500GB). Note: If SSDs are not
  /// attached, it also contains the HDFS data blocks and Hadoop working directories.
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// The disk type of the primary disk attached to each node.
  /// One of `"pd-ssd"` or `"pd-standard"`. Defaults to `"pd-standard"`.
  final pulumi.Input<String?>? bootDiskType,

  /// Optional. Interface type of local SSDs (default is "scsi").
  /// Valid values: "scsi" (Small Computer System Interface), "nvme" (Non-Volatile
  /// Memory Express). See
  /// [local SSD performance](https://cloud.google.com/compute/docs/disks/local-ssd#performance).
  final pulumi.Input<String?>? localSsdInterface,

  /// The amount of local SSD disks that will be
  /// attached to each master cluster node. Defaults to 0.
  final pulumi.Input<int?>? numLocalSsds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDiskConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterConfigMasterConfigDiskConfigAttachedDiskConfig>,
            List<Map<String, dynamic>>
          >(
            attachedDiskConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigMasterConfigDiskConfigAttachedDiskConfig,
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
          ClusterClusterConfigMasterConfigDiskConfigAttachedDiskConfig.fromMap,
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
