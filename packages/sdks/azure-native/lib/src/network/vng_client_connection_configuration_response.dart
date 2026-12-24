// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'sub_resource_response.dart';

/// A vpn client connection configuration for client connection configuration.
class const VngClientConnectionConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the VngClientConnectionConfiguration resource.
  required final pulumi.Input<String> provisioningState,

  /// List of references to virtualNetworkGatewayPolicyGroups
  required final pulumi.Input<List<SubResourceResponse>>
  virtualNetworkGatewayPolicyGroups,

  /// The reference to the address space resource which represents Address space for P2S VpnClient.
  required final pulumi.Input<AddressSpaceResponse> vpnClientAddressPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'virtualNetworkGatewayPolicyGroups':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkGatewayPolicyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientAddressPool':
          pulumi.Input.mapInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(vpnClientAddressPool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayPolicyGroups: pulumi.decodeInput(
        map['virtualNetworkGatewayPolicyGroups'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      vpnClientAddressPool: pulumi.decodeObjectInput(
        map['vpnClientAddressPool'],
        AddressSpaceResponse.fromMap,
      ),
    );
  }
}
