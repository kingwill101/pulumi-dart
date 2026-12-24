// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet.dart';

/// {@template pulumi_network_virtual_network_appliance_args_doc}
/// The set of arguments for VirtualNetworkAppliance.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_appliance_args_doc}
class const VirtualNetworkApplianceArgs({
  /// Bandwidth of the VirtualNetworkAppliance resource in Gbps.
  final pulumi.Input<String?>? bandwidthInGbps,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The reference to the subnet resource.
  final pulumi.Input<Subnet?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the virtual network appliance.
  final pulumi.Input<String?>? virtualNetworkApplianceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInGbps': ?bandwidthInGbps,
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'virtualNetworkApplianceName': ?virtualNetworkApplianceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthInGbps: pulumi.decodeOptionalInput(
        map['bandwidthInGbps'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkApplianceName: pulumi.decodeOptionalInput(
        map['virtualNetworkApplianceName'],
        pulumi.decodeString,
      ),
    );
  }
}
