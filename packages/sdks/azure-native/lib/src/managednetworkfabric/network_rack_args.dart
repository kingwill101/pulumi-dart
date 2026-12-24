// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_network_rack_args_doc}
/// The set of arguments for NetworkRack.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_rack_args_doc}
class const NetworkRackArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// ARM resource ID of the Network Fabric.
  required final pulumi.Input<String> networkFabricId,

  /// Name of the Network Rack.
  final pulumi.Input<String?>? networkRackName,

  /// Network Rack SKU name.
  final pulumi.Input<dynamic>? networkRackType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'location': ?location,
      'networkFabricId': networkFabricId,
      'networkRackName': ?networkRackName,
      'networkRackType': ?networkRackType,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFabricId: pulumi.decodeInput(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      networkRackName: pulumi.decodeOptionalInput(
        map['networkRackName'],
        pulumi.decodeString,
      ),
      networkRackType: pulumi.decodeOptionalInput(
        map['networkRackType'],
        (value) => value,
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
