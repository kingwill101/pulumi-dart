// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ontap_file_system_disk_iops_configuration.dart';
import 'get_ontap_file_system_endpoint.dart';

/// Result data returned by getOntapFileSystem.
class const GetOntapFileSystemResult({
  /// ARN of the file system.
  final String? arn,

  /// Number of days to retain automatic backups.
  final int? automaticBackupRetentionDays,

  /// Preferred time (in `HH:MM` format) to take daily automatic backups, in the UTC time zone.
  final String? dailyAutomaticBackupStartTime,

  /// File system deployment type.
  final String? deploymentType,

  /// SSD IOPS configuration for the Amazon FSx for NetApp ONTAP file system, specifying the number of provisioned IOPS and the provision mode. See `diskIopsConfiguration` below.
  final List<GetOntapFileSystemDiskIopsConfiguration>? diskIopsConfigurations,

  /// File system's DNS name. You can mount your file system using its DNS name.
  final String? dnsName,

  /// (Multi-AZ only) IP address range in which the endpoints to access your file system exist.
  final String? endpointIpAddressRange,

  /// Management and Intercluster FileSystemEndpoints that are used to access data or to manage the file system using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror. See `endpoints` below.
  final List<GetOntapFileSystemEndpoint>? endpoints,

  /// Number of HA pairs for the file system.
  final int? haPairs,
  final String? id,

  /// ARN for the KMS Key to encrypt the file system at rest.
  final String? kmsKeyId,

  /// IDs of the elastic network interfaces from which a specific file system is accessible.
  final List<String>? networkInterfaceIds,

  /// Network type (`IPV4` or `DUAL`).
  final String? networkType,

  /// AWS account identifier that created the file system.
  final String? ownerId,

  /// Subnet in which you want the preferred file server to be located.
  final String? preferredSubnetId,
  final String? region,

  /// (Multi-AZ only) VPC route tables in which your file system's endpoints exist.
  final List<String>? routeTableIds,

  /// Storage capacity of the file system in gibibytes (GiB).
  final int? storageCapacity,

  /// Type of storage the file system is using. If set to `SSD`, the file system uses solid state drive storage. If set to `HDD`, the file system uses hard disk drive storage.
  final String? storageType,

  /// IDs of the subnets that the file system is accessible from. For the MULTI_AZ_1 file system deployment type, there are two subnet IDs, one for the preferred file server and one for the standby file server. The preferred file server subnet identified in the `preferredSubnetId` property.
  final List<String>? subnetIds,

  /// Tags associated with the file system.
  final Map<String, String>? tags,

  /// Sustained throughput of an Amazon FSx file system in Megabytes per second (MBps). If the file system uses multiple HA pairs this will equal throuthputCapacityPerHaPair x ha_pairs
  final int? throughputCapacity,

  /// Sustained throughput of each HA pair for an Amazon FSx file system in Megabytes per second (MBps).
  final int? throughputCapacityPerHaPair,

  /// ID of the primary VPC for the file system.
  final String? vpcId,

  /// Preferred start time (in `D:HH:MM` format) to perform weekly maintenance, in the UTC time zone.
  final String? weeklyMaintenanceStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'automaticBackupRetentionDays': ?automaticBackupRetentionDays,
      'dailyAutomaticBackupStartTime': ?dailyAutomaticBackupStartTime,
      'deploymentType': ?deploymentType,
      'diskIopsConfigurations': ?switch (diskIopsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOntapFileSystemDiskIopsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dnsName': ?dnsName,
      'endpointIpAddressRange': ?endpointIpAddressRange,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOntapFileSystemEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'haPairs': ?haPairs,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'networkInterfaceIds': ?networkInterfaceIds,
      'networkType': ?networkType,
      'ownerId': ?ownerId,
      'preferredSubnetId': ?preferredSubnetId,
      'region': ?region,
      'routeTableIds': ?routeTableIds,
      'storageCapacity': ?storageCapacity,
      'storageType': ?storageType,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'throughputCapacity': ?throughputCapacity,
      'throughputCapacityPerHaPair': ?throughputCapacityPerHaPair,
      'vpcId': ?vpcId,
      'weeklyMaintenanceStartTime': ?weeklyMaintenanceStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      automaticBackupRetentionDays: pulumi.decodeOptional(
        map['automaticBackupRetentionDays'],
        pulumi.decodeInt,
      ),
      dailyAutomaticBackupStartTime: pulumi.decodeOptional(
        map['dailyAutomaticBackupStartTime'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptional(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      diskIopsConfigurations: pulumi.decodeOptional(
        map['diskIopsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapFileSystemDiskIopsConfiguration.fromMap,
        ),
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      endpointIpAddressRange: pulumi.decodeOptional(
        map['endpointIpAddressRange'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetOntapFileSystemEndpoint.fromMap),
      ),
      haPairs: pulumi.decodeOptional(map['haPairs'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      networkInterfaceIds: pulumi.decodeOptional(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      preferredSubnetId: pulumi.decodeOptional(
        map['preferredSubnetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routeTableIds: pulumi.decodeOptional(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageCapacity: pulumi.decodeOptional(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputCapacity: pulumi.decodeOptional(
        map['throughputCapacity'],
        pulumi.decodeInt,
      ),
      throughputCapacityPerHaPair: pulumi.decodeOptional(
        map['throughputCapacityPerHaPair'],
        pulumi.decodeInt,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      weeklyMaintenanceStartTime: pulumi.decodeOptional(
        map['weeklyMaintenanceStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
