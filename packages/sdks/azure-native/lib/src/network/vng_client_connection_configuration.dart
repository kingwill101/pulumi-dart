// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'sub_resource.dart';

/// A vpn client connection configuration for client connection configuration.
class const VngClientConnectionConfiguration({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// List of references to virtualNetworkGatewayPolicyGroups
  required final pulumi.Input<List<SubResource>>
  virtualNetworkGatewayPolicyGroups,

  /// The reference to the address space resource which represents Address space for P2S VpnClient.
  required final pulumi.Input<AddressSpace> vpnClientAddressPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'virtualNetworkGatewayPolicyGroups':
          pulumi.Input.mapInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkGatewayPolicyGroups,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpnClientAddressPool':
          pulumi.Input.mapInputValue<AddressSpace, Map<String, dynamic>>(
            vpnClientAddressPool,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      virtualNetworkGatewayPolicyGroups: pulumi.decodeInput(
        map['virtualNetworkGatewayPolicyGroups'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      vpnClientAddressPool: pulumi.decodeObjectInput(
        map['vpnClientAddressPool'],
        AddressSpace.fromMap,
      ),
    );
  }
}
