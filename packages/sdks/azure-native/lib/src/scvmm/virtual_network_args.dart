// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_scvmm_virtual_network_args_doc}
/// The set of arguments for VirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_scvmm_virtual_network_args_doc}
class const VirtualNetworkArgs({
  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Gets or sets the inventory Item ID for the resource.
  final pulumi.Input<String?>? inventoryItemId,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Unique ID of the virtual network.
  final pulumi.Input<String?>? uuid,

  /// Name of the VirtualNetwork.
  final pulumi.Input<String?>? virtualNetworkName,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final pulumi.Input<String?>? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'inventoryItemId': ?inventoryItemId,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'uuid': ?uuid,
      'virtualNetworkName': ?virtualNetworkName,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      inventoryItemId: pulumi.decodeOptionalInput(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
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
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      virtualNetworkName: pulumi.decodeOptionalInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
      vmmServerId: pulumi.decodeOptionalInput(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
