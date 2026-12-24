// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNetworkGatewayIpConfiguration({
  /// The resource ID of the IP configuration.
  required final pulumi.Input<String> id,

  /// Specifies the name of the Virtual Network Gateway.
  required final pulumi.Input<String> name,

  /// The Private IP Address associated with the Virtual Network Gateway.
  required final pulumi.Input<String> privateIpAddress,

  /// Defines how the private IP address
  /// of the gateways virtual interface is assigned.
  required final pulumi.Input<String> privateIpAddressAllocation,

  /// The ID of the Public IP Address associated
  /// with the Virtual Network Gateway.
  required final pulumi.Input<String> publicIpAddressId,

  /// The ID of the gateway subnet of a virtual network in
  /// which the virtual network gateway will be created. It is mandatory that
  /// the associated subnet is named `GatewaySubnet`. Therefore, each virtual
  /// network can contain at most a single Virtual Network Gateway.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'privateIpAddress': privateIpAddress,
      'privateIpAddressAllocation': privateIpAddressAllocation,
      'publicIpAddressId': publicIpAddressId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressAllocation: pulumi.decodeInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
