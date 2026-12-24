// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipam_pool_properties.dart';

/// {@template pulumi_network_ipam_pool_args_doc}
/// The set of arguments for IpamPool.
/// {@endtemplate}
/// {@macro pulumi_network_ipam_pool_args_doc}
class const IpamPoolArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// IP Address Manager Pool resource name.
  final pulumi.Input<String?>? poolName,

  /// Properties of IpamPool resource properties which are specific to the Pool resource.
  required final pulumi.Input<IpamPoolProperties> properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'networkManagerName': networkManagerName,
      'poolName': ?poolName,
      'properties':
          pulumi.Input.mapInputValue<IpamPoolProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        IpamPoolProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
