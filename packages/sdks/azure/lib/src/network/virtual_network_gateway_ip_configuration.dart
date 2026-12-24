// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayIpConfiguration({
  /// A user-defined name of the IP configuration. Defaults to `vnetGatewayConfig`.
  final pulumi.Input<String?>? name,

  /// Defines how the private IP address of the gateways virtual interface is assigned. The only valid value is `Dynamic` for Virtual Network Gateway (`Static` is not supported by the service yet). Defaults to `Dynamic`.
  final pulumi.Input<String?>? privateIpAddressAllocation,

  /// The ID of the public IP address to associate with the Virtual Network Gateway.
  ///
  /// &gt; **Note:** `publicIpAddressId` should not be specified when `type` is set to `ExpressRoute`.
  final pulumi.Input<String?>? publicIpAddressId,

  /// The ID of the gateway subnet of a virtual network in which the virtual network gateway will be created. It is mandatory that the associated subnet is named `GatewaySubnet`. Therefore, each virtual network can contain at most a single Virtual Network Gateway.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'privateIpAddressAllocation': ?privateIpAddressAllocation,
      'publicIpAddressId': ?publicIpAddressId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpAddressAllocation: pulumi.decodeOptionalInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
