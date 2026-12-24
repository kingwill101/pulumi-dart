// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineManagerVirtualMachineInstanceNetworkInterface({
  /// The IPv4 address type. Possible values are `Dynamic` and `Static`.
  final pulumi.Input<String?>? ipv4AddressType,

  /// The IPv6 address type. Possible values are `Dynamic` and `Static`.
  final pulumi.Input<String?>? ipv6AddressType,

  /// The MAC address type. Possible values are `Dynamic` and `Static`.
  final pulumi.Input<String?>? macAddressType,

  /// The name of the Virtual Network in System Center Virtual Machine Manager Server that the Network Interface is connected to.
  required final pulumi.Input<String> name,

  /// The ID of the System Center Virtual Machine Manager Virtual Network to connect the Network Interface.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4AddressType': ?ipv4AddressType,
      'ipv6AddressType': ?ipv6AddressType,
      'macAddressType': ?macAddressType,
      'name': name,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4AddressType: pulumi.decodeOptionalInput(
        map['ipv4AddressType'],
        pulumi.decodeString,
      ),
      ipv6AddressType: pulumi.decodeOptionalInput(
        map['ipv6AddressType'],
        pulumi.decodeString,
      ),
      macAddressType: pulumi.decodeOptionalInput(
        map['macAddressType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
