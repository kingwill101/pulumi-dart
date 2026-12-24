// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrderableDbInstance.
class const GetOrderableDbInstanceResult({
  /// Availability zones where the instance is available.
  final List<String>? availabilityZones,
  final String? engine,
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
  final List<String>? preferredInstanceClasses,

  /// Whether a DB instance can have a read replica.
  final bool? readReplicaCapable,
  final String? region,

  /// Storage type for a DB instance.
  final String? storageType,

  /// Whether a DB instance supports Enhanced Monitoring at intervals from 1 to 60 seconds.
  final bool? supportsEnhancedMonitoring,

  /// Whether a DB instance supports IAM database authentication.
  final bool? supportsIamDatabaseAuthentication,

  /// Whether a DB instance supports provisioned IOPS.
  final bool? supportsIops,

  /// Whether a DB instance supports Performance Insights.
  final bool? supportsPerformanceInsights,

  /// Whether a DB instance supports encrypted storage.
  final bool? supportsStorageEncryption,
  final bool? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'engine': ?engine,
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
      'preferredInstanceClasses': ?preferredInstanceClasses,
      'readReplicaCapable': ?readReplicaCapable,
      'region': ?region,
      'storageType': ?storageType,
      'supportsEnhancedMonitoring': ?supportsEnhancedMonitoring,
      'supportsIamDatabaseAuthentication': ?supportsIamDatabaseAuthentication,
      'supportsIops': ?supportsIops,
      'supportsPerformanceInsights': ?supportsPerformanceInsights,
      'supportsStorageEncryption': ?supportsStorageEncryption,
      'vpc': ?vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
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
      supportsEnhancedMonitoring: pulumi.decodeOptional(
        map['supportsEnhancedMonitoring'],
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
      supportsPerformanceInsights: pulumi.decodeOptional(
        map['supportsPerformanceInsights'],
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
