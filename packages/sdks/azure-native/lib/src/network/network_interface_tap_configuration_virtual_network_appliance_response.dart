// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_tap_virtual_network_appliance_response.dart';

/// Tap configuration in a Network Interface.
class const NetworkInterfaceTapConfigurationVirtualNetworkApplianceResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the network interface tap configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The reference to the Virtual Network Tap resource.
  final pulumi.Input<VirtualNetworkTapVirtualNetworkApplianceResponse?>?
  virtualNetworkTap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
      'virtualNetworkTap':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkTapVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(virtualNetworkTap, (value) => value.toMap()),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualNetworkTap: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkTap'],
        VirtualNetworkTapVirtualNetworkApplianceResponse.fromMap,
      ),
    );
  }
}
