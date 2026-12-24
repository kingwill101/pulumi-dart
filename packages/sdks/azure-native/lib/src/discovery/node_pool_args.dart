// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_properties.dart';

/// {@template pulumi_discovery_node_pool_args_doc}
/// The set of arguments for NodePool.
/// {@endtemplate}
/// {@macro pulumi_discovery_node_pool_args_doc}
class const NodePoolArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the NodePool
  final pulumi.Input<String?>? nodePoolName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<NodePoolProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Supercomputer
  required final pulumi.Input<String> supercomputerName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'nodePoolName': ?nodePoolName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'supercomputerName': supercomputerName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      nodePoolName: pulumi.decodeOptionalInput(
        map['nodePoolName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NodePoolProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supercomputerName: pulumi.decodeInput(
        map['supercomputerName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
