// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_elastic_pool_skus.dart';

/// Result data returned by getElasticPool.
class const GetElasticPoolResult({
  /// The type of enclave being used by the elastic pool.
  final String? enclaveType,

  /// Specifies the number of high availability replicas for the elastic pool.
  final int? highAvailabilityReplicaCount,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The license type to apply for this elastic pool.
  final String? licenseType,

  /// Specifies the supported Azure location where the resource exists.
  final String? location,

  /// The max data size of the elastic pool in bytes.
  final int? maxSizeBytes,

  /// The max data size of the elastic pool in gigabytes.
  final double? maxSizeGb,

  /// Specifies the SKU Name for this Elasticpool.
  final String? name,

  /// The maximum capacity any one database can consume.
  final int? perDbMaxCapacity,

  /// The minimum capacity all databases are guaranteed.
  final int? perDbMinCapacity,
  final String? resourceGroupName,
  final String? serverName,

  /// A `sku` block as defined below.
  final List<GetElasticPoolSkus>? skus,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// Whether or not this elastic pool is zone redundant.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enclaveType': ?enclaveType,
      'highAvailabilityReplicaCount': ?highAvailabilityReplicaCount,
      'id': ?id,
      'licenseType': ?licenseType,
      'location': ?location,
      'maxSizeBytes': ?maxSizeBytes,
      'maxSizeGb': ?maxSizeGb,
      'name': ?name,
      'perDbMaxCapacity': ?perDbMaxCapacity,
      'perDbMinCapacity': ?perDbMinCapacity,
      'resourceGroupName': ?resourceGroupName,
      'serverName': ?serverName,
      'skus': ?switch (skus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetElasticPoolSkus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enclaveType: pulumi.decodeOptional(
        map['enclaveType'],
        pulumi.decodeString,
      ),
      highAvailabilityReplicaCount: pulumi.decodeOptional(
        map['highAvailabilityReplicaCount'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxSizeBytes: pulumi.decodeOptional(
        map['maxSizeBytes'],
        pulumi.decodeInt,
      ),
      maxSizeGb: pulumi.decodeOptional(map['maxSizeGb'], pulumi.decodeNumber),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perDbMaxCapacity: pulumi.decodeOptional(
        map['perDbMaxCapacity'],
        pulumi.decodeInt,
      ),
      perDbMinCapacity: pulumi.decodeOptional(
        map['perDbMinCapacity'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptional(map['serverName'], pulumi.decodeString),
      skus: pulumi.decodeOptional(
        map['skus'],
        (value) => pulumi.decodeObjectList(value, GetElasticPoolSkus.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
