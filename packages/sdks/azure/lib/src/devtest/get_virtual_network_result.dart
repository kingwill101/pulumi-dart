// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_network_allowed_subnet.dart';
import 'get_virtual_network_subnet_override.dart';

/// Result data returned by getVirtualNetwork.
class const GetVirtualNetworkResult({
  /// The list of subnets enabled for the virtual network as defined below.
  final List<GetVirtualNetworkAllowedSubnet>? allowedSubnets,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? labName,
  final String? name,
  final String? resourceGroupName,

  /// The list of permission overrides for the subnets as defined below.
  final List<GetVirtualNetworkSubnetOverride>? subnetOverrides,

  /// The unique immutable identifier of the virtual network.
  final String? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSubnets': ?switch (allowedSubnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualNetworkAllowedSubnet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'labName': ?labName,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'subnetOverrides': ?switch (subnetOverrides) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualNetworkSubnetOverride,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSubnets: pulumi.decodeOptional(
        map['allowedSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkAllowedSubnet.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labName: pulumi.decodeOptional(map['labName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetOverrides: pulumi.decodeOptional(
        map['subnetOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkSubnetOverride.fromMap,
        ),
      ),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
