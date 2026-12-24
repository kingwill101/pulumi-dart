// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_tap_interface_endpoint_response.dart';

/// Tap configuration in a Network Interface
class const NetworkInterfaceTapConfigurationResponseV1({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the network interface tap configuration. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  required final pulumi.Input<String> provisioningState,

  /// Sub Resource type.
  required final pulumi.Input<String> type,

  /// The reference of the Virtual Network Tap resource.
  final pulumi.Input<VirtualNetworkTapInterfaceEndpointResponse?>?
  virtualNetworkTap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
      'virtualNetworkTap':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkTapInterfaceEndpointResponse,
            Map<String, dynamic>
          >(virtualNetworkTap, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualNetworkTap: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkTap'],
        VirtualNetworkTapInterfaceEndpointResponse.fromMap,
      ),
    );
  }
}
