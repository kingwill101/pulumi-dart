// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'neighbor_group_destination.dart';

/// {@template pulumi_managednetworkfabric_neighbor_group_args_doc}
/// The set of arguments for NeighborGroup.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_neighbor_group_args_doc}
class const NeighborGroupArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// An array of destination IPv4 Addresses or IPv6 Addresses.
  required final pulumi.Input<NeighborGroupDestination> destination,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Neighbor Group.
  final pulumi.Input<String?>? neighborGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'destination':
          pulumi.Input.mapInputValue<
            NeighborGroupDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'location': ?location,
      'neighborGroupName': ?neighborGroupName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        NeighborGroupDestination.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      neighborGroupName: pulumi.decodeOptionalInput(
        map['neighborGroupName'],
        pulumi.decodeString,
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
