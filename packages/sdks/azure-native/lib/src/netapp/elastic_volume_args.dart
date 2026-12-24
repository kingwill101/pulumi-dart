// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_volume_properties.dart';

/// {@template pulumi_netapp_elastic_volume_args_doc}
/// The set of arguments for ElasticVolume.
/// {@endtemplate}
/// {@macro pulumi_netapp_elastic_volume_args_doc}
class const ElasticVolumeArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the ElasticCapacityPool
  required final pulumi.Input<String> poolName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ElasticVolumeProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the ElasticVolume
  final pulumi.Input<String?>? volumeName,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'location': ?location,
      'poolName': poolName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'volumeName': ?volumeName,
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
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ElasticVolumeProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
