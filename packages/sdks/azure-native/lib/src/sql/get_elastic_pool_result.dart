// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_pool_per_database_settings_response.dart';
import 'sku_response.dart';

/// Result data returned by getElasticPool.
class const GetElasticPoolResult({
  /// Time in minutes after which elastic pool is automatically paused. A value of -1 means that automatic pause is disabled
  final int? autoPauseDelay,

  /// Specifies the availability zone the pool's primary replica is pinned to.
  final String? availabilityZone,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the elastic pool (ISO8601 format).
  final String? creationDate,

  /// The number of secondary replicas associated with the Business Critical, Premium, or Hyperscale edition elastic pool that are used to provide high availability. Applicable only to Hyperscale elastic pools.
  final int? highAvailabilityReplicaCount,

  /// Resource ID.
  final String? id,

  /// Kind of elastic pool. This is metadata used for the Azure portal experience.
  final String? kind,

  /// The license type to apply for this elastic pool.
  final String? licenseType,

  /// Resource location.
  final String? location,

  /// Maintenance configuration id assigned to the elastic pool. This configuration defines the period when the maintenance updates will will occur.
  final String? maintenanceConfigurationId,

  /// The storage limit for the database elastic pool in bytes.
  final double? maxSizeBytes,

  /// Minimal capacity that serverless pool will not shrink below, if not paused
  final double? minCapacity,

  /// Resource name.
  final String? name,

  /// The per database settings for the elastic pool.
  final ElasticPoolPerDatabaseSettingsResponse? perDatabaseSettings,

  /// Type of enclave requested on the elastic pool.
  final String? preferredEnclaveType,

  /// The elastic pool SKU.
  ///
  /// The list of SKUs may vary by region and support offer. To determine the SKUs (including the SKU name, tier/edition, family, and capacity) that are available to your subscription in an Azure region, use the `Capabilities_ListByLocation` REST API or the following command:
  ///
  /// ```azurecli
  /// az sql elastic-pool list-editions -l <location> -o table
  /// ````
  final SkuResponse? sku,

  /// The state of the elastic pool.
  final String? state,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// Whether or not this elastic pool is zone redundant, which means the replicas of this elastic pool will be spread across multiple availability zones.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPauseDelay': ?autoPauseDelay,
      'availabilityZone': ?availabilityZone,
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'highAvailabilityReplicaCount': ?highAvailabilityReplicaCount,
      'id': ?id,
      'kind': ?kind,
      'licenseType': ?licenseType,
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'maxSizeBytes': ?maxSizeBytes,
      'minCapacity': ?minCapacity,
      'name': ?name,
      'perDatabaseSettings': ?perDatabaseSettings?.toMap(),
      'preferredEnclaveType': ?preferredEnclaveType,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'tags': ?tags,
      'type': ?type,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPauseDelay: pulumi.decodeOptional(
        map['autoPauseDelay'],
        pulumi.decodeInt,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      highAvailabilityReplicaCount: pulumi.decodeOptional(
        map['highAvailabilityReplicaCount'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceConfigurationId: pulumi.decodeOptional(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      maxSizeBytes: pulumi.decodeOptional(
        map['maxSizeBytes'],
        pulumi.decodeNumber,
      ),
      minCapacity: pulumi.decodeOptional(
        map['minCapacity'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perDatabaseSettings: pulumi.decodeNullableObject(
        map['perDatabaseSettings'],
        ElasticPoolPerDatabaseSettingsResponse.fromMap,
      ),
      preferredEnclaveType: pulumi.decodeOptional(
        map['preferredEnclaveType'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
