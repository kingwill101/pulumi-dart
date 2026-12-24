// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrderableDbInstance.
class const GetOrderableDbInstanceResult({
  final String? availabilityZoneGroup,

  /// Availability zones where the instance is available.
  final List<String>? availabilityZones,
  final String? engine,
  final bool? engineLatestVersion,
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceClass,
  final String? licenseModel,

  /// Maximum total provisioned IOPS for a DB instance.
  final int? maxIopsPerDbInstance,

  /// Maximum provisioned IOPS per GiB for a DB instance.
  final double? maxIopsPerGib,

  /// Maximum storage size for a DB instance.
  final int? maxStorageSize,

  /// Minimum total provisioned IOPS for a DB instance.
  final int? minIopsPerDbInstance,

  /// Minimum provisioned IOPS per GiB for a DB instance.
  final double? minIopsPerGib,

  /// Minimum storage size for a DB instance.
  final int? minStorageSize,

  /// Whether a DB instance is Multi-AZ capable.
  final bool? multiAzCapable,

  /// Whether a DB instance supports RDS on Outposts.
  final bool? outpostCapable,
  final List<String>? preferredEngineVersions,
  final List<String>? preferredInstanceClasses,
  final bool? readReplicaCapable,
  final String? region,
  final String? storageType,
  final List<String>? supportedEngineModes,
  final List<String>? supportedNetworkTypes,
  final bool? supportsClusters,
  final bool? supportsEnhancedMonitoring,
  final bool? supportsGlobalDatabases,
  final bool? supportsIamDatabaseAuthentication,
  final bool? supportsIops,
  final bool? supportsKerberosAuthentication,
  final bool? supportsMultiAz,
  final bool? supportsPerformanceInsights,
  final bool? supportsStorageAutoscaling,
  final bool? supportsStorageEncryption,
  final bool? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneGroup': ?availabilityZoneGroup,
      'availabilityZones': ?availabilityZones,
      'engine': ?engine,
      'engineLatestVersion': ?engineLatestVersion,
      'engineVersion': ?engineVersion,
      'id': ?id,
      'instanceClass': ?instanceClass,
      'licenseModel': ?licenseModel,
      'maxIopsPerDbInstance': ?maxIopsPerDbInstance,
      'maxIopsPerGib': ?maxIopsPerGib,
      'maxStorageSize': ?maxStorageSize,
      'minIopsPerDbInstance': ?minIopsPerDbInstance,
      'minIopsPerGib': ?minIopsPerGib,
      'minStorageSize': ?minStorageSize,
      'multiAzCapable': ?multiAzCapable,
      'outpostCapable': ?outpostCapable,
      'preferredEngineVersions': ?preferredEngineVersions,
      'preferredInstanceClasses': ?preferredInstanceClasses,
      'readReplicaCapable': ?readReplicaCapable,
      'region': ?region,
      'storageType': ?storageType,
      'supportedEngineModes': ?supportedEngineModes,
      'supportedNetworkTypes': ?supportedNetworkTypes,
      'supportsClusters': ?supportsClusters,
      'supportsEnhancedMonitoring': ?supportsEnhancedMonitoring,
      'supportsGlobalDatabases': ?supportsGlobalDatabases,
      'supportsIamDatabaseAuthentication': ?supportsIamDatabaseAuthentication,
      'supportsIops': ?supportsIops,
      'supportsKerberosAuthentication': ?supportsKerberosAuthentication,
      'supportsMultiAz': ?supportsMultiAz,
      'supportsPerformanceInsights': ?supportsPerformanceInsights,
      'supportsStorageAutoscaling': ?supportsStorageAutoscaling,
      'supportsStorageEncryption': ?supportsStorageEncryption,
      'vpc': ?vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneGroup: pulumi.decodeOptional(
        map['availabilityZoneGroup'],
        pulumi.decodeString,
      ),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineLatestVersion: pulumi.decodeOptional(
        map['engineLatestVersion'],
        pulumi.decodeBool,
      ),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceClass: pulumi.decodeOptional(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      maxIopsPerDbInstance: pulumi.decodeOptional(
        map['maxIopsPerDbInstance'],
        pulumi.decodeInt,
      ),
      maxIopsPerGib: pulumi.decodeOptional(
        map['maxIopsPerGib'],
        pulumi.decodeNumber,
      ),
      maxStorageSize: pulumi.decodeOptional(
        map['maxStorageSize'],
        pulumi.decodeInt,
      ),
      minIopsPerDbInstance: pulumi.decodeOptional(
        map['minIopsPerDbInstance'],
        pulumi.decodeInt,
      ),
      minIopsPerGib: pulumi.decodeOptional(
        map['minIopsPerGib'],
        pulumi.decodeNumber,
      ),
      minStorageSize: pulumi.decodeOptional(
        map['minStorageSize'],
        pulumi.decodeInt,
      ),
      multiAzCapable: pulumi.decodeOptional(
        map['multiAzCapable'],
        pulumi.decodeBool,
      ),
      outpostCapable: pulumi.decodeOptional(
        map['outpostCapable'],
        pulumi.decodeBool,
      ),
      preferredEngineVersions: pulumi.decodeOptional(
        map['preferredEngineVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredInstanceClasses: pulumi.decodeOptional(
        map['preferredInstanceClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readReplicaCapable: pulumi.decodeOptional(
        map['readReplicaCapable'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      supportedEngineModes: pulumi.decodeOptional(
        map['supportedEngineModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedNetworkTypes: pulumi.decodeOptional(
        map['supportedNetworkTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportsClusters: pulumi.decodeOptional(
        map['supportsClusters'],
        pulumi.decodeBool,
      ),
      supportsEnhancedMonitoring: pulumi.decodeOptional(
        map['supportsEnhancedMonitoring'],
        pulumi.decodeBool,
      ),
      supportsGlobalDatabases: pulumi.decodeOptional(
        map['supportsGlobalDatabases'],
        pulumi.decodeBool,
      ),
      supportsIamDatabaseAuthentication: pulumi.decodeOptional(
        map['supportsIamDatabaseAuthentication'],
        pulumi.decodeBool,
      ),
      supportsIops: pulumi.decodeOptional(
        map['supportsIops'],
        pulumi.decodeBool,
      ),
      supportsKerberosAuthentication: pulumi.decodeOptional(
        map['supportsKerberosAuthentication'],
        pulumi.decodeBool,
      ),
      supportsMultiAz: pulumi.decodeOptional(
        map['supportsMultiAz'],
        pulumi.decodeBool,
      ),
      supportsPerformanceInsights: pulumi.decodeOptional(
        map['supportsPerformanceInsights'],
        pulumi.decodeBool,
      ),
      supportsStorageAutoscaling: pulumi.decodeOptional(
        map['supportsStorageAutoscaling'],
        pulumi.decodeBool,
      ),
      supportsStorageEncryption: pulumi.decodeOptional(
        map['supportsStorageEncryption'],
        pulumi.decodeBool,
      ),
      vpc: pulumi.decodeOptional(map['vpc'], pulumi.decodeBool),
    );
  }
}
