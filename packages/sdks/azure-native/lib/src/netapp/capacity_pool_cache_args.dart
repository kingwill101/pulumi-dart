// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_properties.dart';

/// {@template pulumi_netapp_capacity_pool_cache_args_doc}
/// The set of arguments for CapacityPoolCache.
/// {@endtemplate}
/// {@macro pulumi_netapp_capacity_pool_cache_args_doc}
class const CapacityPoolCacheArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The name of the cache resource.
  final pulumi.Input<String?>? cacheName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// Cache properties
  required final pulumi.Input<CacheProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'cacheName': ?cacheName,
      'location': ?location,
      'poolName': poolName,
      'properties':
          pulumi.Input.mapInputValue<CacheProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      cacheName: pulumi.decodeOptionalInput(
        map['cacheName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CacheProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
