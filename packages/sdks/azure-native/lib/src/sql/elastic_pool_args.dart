// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_pool_per_database_settings.dart';
import 'sku.dart';

/// {@template pulumi_sql_elastic_pool_args_doc}
/// The set of arguments for ElasticPool.
/// {@endtemplate}
/// {@macro pulumi_sql_elastic_pool_args_doc}
class const ElasticPoolArgs({
  /// Time in minutes after which elastic pool is automatically paused. A value of -1 means that automatic pause is disabled
  final pulumi.Input<int?>? autoPauseDelay,

  /// Specifies the availability zone the pool's primary replica is pinned to.
  final pulumi.Input<dynamic>? availabilityZone,

  /// The name of the elastic pool.
  final pulumi.Input<String?>? elasticPoolName,

  /// The number of secondary replicas associated with the Business Critical, Premium, or Hyperscale edition elastic pool that are used to provide high availability. Applicable only to Hyperscale elastic pools.
  final pulumi.Input<int?>? highAvailabilityReplicaCount,

  /// The license type to apply for this elastic pool.
  final pulumi.Input<dynamic>? licenseType,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Maintenance configuration id assigned to the elastic pool. This configuration defines the period when the maintenance updates will will occur.
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// The storage limit for the database elastic pool in bytes.
  final pulumi.Input<double?>? maxSizeBytes,

  /// Minimal capacity that serverless pool will not shrink below, if not paused
  final pulumi.Input<double?>? minCapacity,

  /// The per database settings for the elastic pool.
  final pulumi.Input<ElasticPoolPerDatabaseSettings?>? perDatabaseSettings,

  /// Type of enclave requested on the elastic pool.
  final pulumi.Input<dynamic>? preferredEnclaveType,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The elastic pool SKU.
  ///
  /// The list of SKUs may vary by region and support offer. To determine the SKUs (including the SKU name, tier/edition, family, and capacity) that are available to your subscription in an Azure region, use the `Capabilities_ListByLocation` REST API or the following command:
  ///
  /// ```azurecli
  /// az sql elastic-pool list-editions -l <location> -o table
  /// ````
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether or not this elastic pool is zone redundant, which means the replicas of this elastic pool will be spread across multiple availability zones.
  final pulumi.Input<bool?>? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPauseDelay': ?autoPauseDelay,
      'availabilityZone': ?availabilityZone,
      'elasticPoolName': ?elasticPoolName,
      'highAvailabilityReplicaCount': ?highAvailabilityReplicaCount,
      'licenseType': ?licenseType,
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'maxSizeBytes': ?maxSizeBytes,
      'minCapacity': ?minCapacity,
      'perDatabaseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticPoolPerDatabaseSettings,
            Map<String, dynamic>
          >(perDatabaseSettings, (value) => value.toMap()),
      'preferredEnclaveType': ?preferredEnclaveType,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPauseDelay: pulumi.decodeOptionalInput(
        map['autoPauseDelay'],
        pulumi.decodeInt,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        (value) => value,
      ),
      elasticPoolName: pulumi.decodeOptionalInput(
        map['elasticPoolName'],
        pulumi.decodeString,
      ),
      highAvailabilityReplicaCount: pulumi.decodeOptionalInput(
        map['highAvailabilityReplicaCount'],
        pulumi.decodeInt,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfigurationId: pulumi.decodeOptionalInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      maxSizeBytes: pulumi.decodeOptionalInput(
        map['maxSizeBytes'],
        pulumi.decodeNumber,
      ),
      minCapacity: pulumi.decodeOptionalInput(
        map['minCapacity'],
        pulumi.decodeNumber,
      ),
      perDatabaseSettings: pulumi.decodeOptionalObjectInput(
        map['perDatabaseSettings'],
        ElasticPoolPerDatabaseSettings.fromMap,
      ),
      preferredEnclaveType: pulumi.decodeOptionalInput(
        map['preferredEnclaveType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
