// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Interface model
class const NetworkInterfaces({
  /// Gets or sets the ipv4 address type.
  final pulumi.Input<dynamic>? ipv4AddressType,

  /// Gets or sets the ipv6 address type.
  final pulumi.Input<dynamic>? ipv6AddressType,

  /// Gets or sets the nic MAC address.
  final pulumi.Input<String?>? macAddress,

  /// Gets or sets the mac address type.
  final pulumi.Input<dynamic>? macAddressType,

  /// Gets or sets the name of the network interface.
  final pulumi.Input<String?>? name,

  /// Gets or sets the nic id.
  final pulumi.Input<String?>? nicId,

  /// Gets or sets the ARM Id of the Microsoft.ScVmm/virtualNetwork resource to connect the nic.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4AddressType': ?ipv4AddressType,
      'ipv6AddressType': ?ipv6AddressType,
      'macAddress': ?macAddress,
      'macAddressType': ?macAddressType,
      'name': ?name,
      'nicId': ?nicId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4AddressType: pulumi.decodeOptionalInput(
        map['ipv4AddressType'],
        (value) => value,
      ),
      ipv6AddressType: pulumi.decodeOptionalInput(
        map['ipv6AddressType'],
        (value) => value,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      macAddressType: pulumi.decodeOptionalInput(
        map['macAddressType'],
        (value) => value,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nicId: pulumi.decodeOptionalInput(map['nicId'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
