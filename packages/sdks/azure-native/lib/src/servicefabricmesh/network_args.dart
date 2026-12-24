// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_resource_properties.dart';

/// {@template pulumi_servicefabricmesh_network_args_doc}
/// The set of arguments for Network.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_network_args_doc}
class const NetworkArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The identity of the network.
  final pulumi.Input<String?>? networkResourceName,

  /// Describes properties of a network resource.
  required final pulumi.Input<NetworkResourceProperties> properties,

  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'networkResourceName': ?networkResourceName,
      'properties':
          pulumi.Input.mapInputValue<
            NetworkResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      networkResourceName: pulumi.decodeOptionalInput(
        map['networkResourceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        NetworkResourceProperties.fromMap,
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
