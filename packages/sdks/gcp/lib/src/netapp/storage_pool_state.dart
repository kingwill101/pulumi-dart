// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StoragePool resources.
class const StoragePoolState({
  /// Specifies the Active Directory policy to be used. Format: `projects/{{project}}/locations/{{location}}/activeDirectories/{{name}}`.
  /// The policy needs to be in the same location as the storage pool.
  final pulumi.Input<String?>? activeDirectory,

  /// Optional. True if the storage pool supports Auto Tiering enabled volumes. Default is false.
  /// Auto-tiering can be enabled after storage pool creation but it can't be disabled once enabled.
  final pulumi.Input<bool?>? allowAutoTiering,

  /// Available throughput of the storage pool (in MiB/s).
  final pulumi.Input<double?>? availableThroughputMibps,

  /// Capacity of the storage pool (in GiB).
  final pulumi.Input<String?>? capacityGib,

  /// Total cold tier data rounded down to the nearest GiB used by the storage pool.
  final pulumi.Input<String?>? coldTierSizeUsedGib,

  /// Optional. True if using Independent Scaling of capacity and performance (Hyperdisk). Default is false.
  final pulumi.Input<bool?>? customPerformanceEnabled,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Flag indicating that the hot-tier threshold will be auto-increased by 10% of the hot-tier when it hits 100%. Default is true.
  /// The increment will kick in only if the new size after increment is still less than or equal to storage pool size.
  final pulumi.Input<bool?>? enableHotTierAutoResize,

  /// Reports if volumes in the pool are encrypted using a Google-managed encryption key or CMEK.
  final pulumi.Input<String?>? encryptionType,

  /// Total hot tier capacity for the Storage Pool. It is applicable only to Flex service level.
  /// It should be less than the minimum storage pool size and cannot be more than the current storage pool size. It cannot be decreased once set.
  final pulumi.Input<String?>? hotTierSizeGib,

  /// Total hot tier data rounded down to the nearest GiB used by the storage pool.
  final pulumi.Input<String?>? hotTierSizeUsedGib,

  /// Specifies the CMEK policy to be used for volume encryption. Format: `projects/{{project}}/locations/{{location}}/kmsConfigs/{{name}}`.
  /// The policy needs to be in the same location as the storage pool.
  final pulumi.Input<String?>? kmsConfig,

  /// Labels as key value pairs. Example: `{ "owner": "Bob", "department": "finance", "purpose": "testing" }`.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// When enabled, the volumes uses Active Directory as LDAP name service for UID/GID lookups. Required to enable extended group support for NFSv3,
  /// using security identifiers for NFSv4.1 or principal names for kerberized NFSv4.1.
  final pulumi.Input<bool?>? ldapEnabled,

  /// Name of the location. For zonal Flex pools specify a zone name, in all other cases a region name.
  final pulumi.Input<String?>? location,

  /// Mode of the storage pool.
  /// The operational mode of the storage pool. ONTAP mode enables operations
  /// via ONTAP Mode APIs, while DEFAULT mode enables operations via NetApp Volumes APIs.
  /// If not specified during creation, the mode defaults to DEFAULT.
  /// Possible values are: `MODE_UNSPECIFIED`, `DEFAULT`, `ONTAP`.
  final pulumi.Input<String?>? mode,

  /// The resource name of the storage pool. Needs to be unique per location/region.
  final pulumi.Input<String?>? name,

  /// VPC network name with format: `projects/{{project}}/global/networks/{{network}}`
  final pulumi.Input<String?>? network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// QoS (Quality of Service) type of the storage pool.
  /// Possible values are: AUTO, MANUAL.
  /// Possible values are: `QOS_TYPE_UNSPECIFIED`, `AUTO`, `MANUAL`.
  final pulumi.Input<String?>? qosType,

  /// Specifies the replica zone for regional Flex pools. `zone` and `replicaZone` values can be swapped to initiate a
  /// [zone switch](https://cloud.google.com/netapp/volumes/docs/configure-and-use/storage-pools/edit-or-delete-storage-pool#switch_active_and_replica_zones).
  final pulumi.Input<String?>? replicaZone,

  /// The scale type of the storage pool. Defaults to `SCALE_TYPE_DEFAULT` if not specified.
  /// Possible values are: `SCALE_TYPE_UNSPECIFIED`, `SCALE_TYPE_DEFAULT`, `SCALE_TYPE_SCALEOUT`.
  final pulumi.Input<String?>? scaleType,

  /// Service level of the storage pool.
  /// Possible values are: `PREMIUM`, `EXTREME`, `STANDARD`, `FLEX`.
  final pulumi.Input<String?>? serviceLevel,

  /// Optional. Custom Performance Total IOPS of the pool If not provided, it will be calculated based on the totalThroughputMibps
  final pulumi.Input<String?>? totalIops,

  /// Optional. Custom Performance Total Throughput of the pool (in MiB/s).
  final pulumi.Input<String?>? totalThroughputMibps,

  /// Type of the storage pool.
  /// This field is used to control whether the pool supports FILE based volumes only or UNIFIED (both FILE and BLOCK) volumes.
  /// If not specified during creation, it defaults to FILE.
  /// Possible values are: `STORAGE_POOL_TYPE_UNSPECIFIED`, `FILE`, `UNIFIED`.
  final pulumi.Input<String?>? type,

  /// Size allocated to volumes in the storage pool (in GiB).
  final pulumi.Input<String?>? volumeCapacityGib,

  /// Number of volume in the storage pool.
  final pulumi.Input<int?>? volumeCount,

  /// Specifies the active zone for regional Flex pools. `zone` and `replicaZone` values can be swapped to initiate a
  /// [zone switch](https://cloud.google.com/netapp/volumes/docs/configure-and-use/storage-pools/edit-or-delete-storage-pool#switch_active_and_replica_zones).
  /// If you want to create a zonal Flex pool, specify a zone name for `location` and omit `zone`.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory': ?activeDirectory,
      'allowAutoTiering': ?allowAutoTiering,
      'availableThroughputMibps': ?availableThroughputMibps,
      'capacityGib': ?capacityGib,
      'coldTierSizeUsedGib': ?coldTierSizeUsedGib,
      'customPerformanceEnabled': ?customPerformanceEnabled,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'enableHotTierAutoResize': ?enableHotTierAutoResize,
      'encryptionType': ?encryptionType,
      'hotTierSizeGib': ?hotTierSizeGib,
      'hotTierSizeUsedGib': ?hotTierSizeUsedGib,
      'kmsConfig': ?kmsConfig,
      'labels': ?labels,
      'ldapEnabled': ?ldapEnabled,
      'location': ?location,
      'mode': ?mode,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'qosType': ?qosType,
      'replicaZone': ?replicaZone,
      'scaleType': ?scaleType,
      'serviceLevel': ?serviceLevel,
      'totalIops': ?totalIops,
      'totalThroughputMibps': ?totalThroughputMibps,
      'type': ?type,
      'volumeCapacityGib': ?volumeCapacityGib,
      'volumeCount': ?volumeCount,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalInput(
        map['activeDirectory'],
        pulumi.decodeString,
      ),
      allowAutoTiering: pulumi.decodeOptionalInput(
        map['allowAutoTiering'],
        pulumi.decodeBool,
      ),
      availableThroughputMibps: pulumi.decodeOptionalInput(
        map['availableThroughputMibps'],
        pulumi.decodeNumber,
      ),
      capacityGib: pulumi.decodeOptionalInput(
        map['capacityGib'],
        pulumi.decodeString,
      ),
      coldTierSizeUsedGib: pulumi.decodeOptionalInput(
        map['coldTierSizeUsedGib'],
        pulumi.decodeString,
      ),
      customPerformanceEnabled: pulumi.decodeOptionalInput(
        map['customPerformanceEnabled'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableHotTierAutoResize: pulumi.decodeOptionalInput(
        map['enableHotTierAutoResize'],
        pulumi.decodeBool,
      ),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      hotTierSizeGib: pulumi.decodeOptionalInput(
        map['hotTierSizeGib'],
        pulumi.decodeString,
      ),
      hotTierSizeUsedGib: pulumi.decodeOptionalInput(
        map['hotTierSizeUsedGib'],
        pulumi.decodeString,
      ),
      kmsConfig: pulumi.decodeOptionalInput(
        map['kmsConfig'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ldapEnabled: pulumi.decodeOptionalInput(
        map['ldapEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      qosType: pulumi.decodeOptionalInput(map['qosType'], pulumi.decodeString),
      replicaZone: pulumi.decodeOptionalInput(
        map['replicaZone'],
        pulumi.decodeString,
      ),
      scaleType: pulumi.decodeOptionalInput(
        map['scaleType'],
        pulumi.decodeString,
      ),
      serviceLevel: pulumi.decodeOptionalInput(
        map['serviceLevel'],
        pulumi.decodeString,
      ),
      totalIops: pulumi.decodeOptionalInput(
        map['totalIops'],
        pulumi.decodeString,
      ),
      totalThroughputMibps: pulumi.decodeOptionalInput(
        map['totalThroughputMibps'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      volumeCapacityGib: pulumi.decodeOptionalInput(
        map['volumeCapacityGib'],
        pulumi.decodeString,
      ),
      volumeCount: pulumi.decodeOptionalInput(
        map['volumeCount'],
        pulumi.decodeInt,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
