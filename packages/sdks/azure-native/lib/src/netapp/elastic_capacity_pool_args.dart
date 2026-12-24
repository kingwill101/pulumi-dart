// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_capacity_pool_properties.dart';

/// {@template pulumi_netapp_elastic_capacity_pool_args_doc}
/// The set of arguments for ElasticCapacityPool.
/// {@endtemplate}
/// {@macro pulumi_netapp_elastic_capacity_pool_args_doc}
class const ElasticCapacityPoolArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the ElasticCapacityPool
  final pulumi.Input<String?>? poolName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ElasticCapacityPoolProperties?>? properties,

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
      'location': ?location,
      'poolName': ?poolName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticCapacityPoolProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ElasticCapacityPoolProperties.fromMap,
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
