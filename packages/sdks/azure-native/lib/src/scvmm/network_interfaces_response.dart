// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Interface model
class const NetworkInterfacesResponse({
  /// Gets the display name of the network interface as shown in the vmmServer. This is the fallback label for a NIC when the name is not set.
  required final pulumi.Input<String> displayName,

  /// Gets or sets the ipv4 address type.
  final pulumi.Input<String?>? ipv4AddressType,

  /// Gets or sets the nic ipv4 addresses.
  required final pulumi.Input<List<String>> ipv4Addresses,

  /// Gets or sets the ipv6 address type.
  final pulumi.Input<String?>? ipv6AddressType,

  /// Gets or sets the nic ipv6 addresses.
  required final pulumi.Input<List<String>> ipv6Addresses,

  /// Gets or sets the nic MAC address.
  final pulumi.Input<String?>? macAddress,

  /// Gets or sets the mac address type.
  final pulumi.Input<String?>? macAddressType,

  /// Gets or sets the name of the network interface.
  final pulumi.Input<String?>? name,

  /// Gets or sets the name of the virtual network in vmmServer that the nic is connected to.
  required final pulumi.Input<String> networkName,

  /// Gets or sets the nic id.
  final pulumi.Input<String?>? nicId,

  /// Gets or sets the ARM Id of the Microsoft.ScVmm/virtualNetwork resource to connect the nic.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'ipv4AddressType': ?ipv4AddressType,
      'ipv4Addresses': ipv4Addresses,
      'ipv6AddressType': ?ipv6AddressType,
      'ipv6Addresses': ipv6Addresses,
      'macAddress': ?macAddress,
      'macAddressType': ?macAddressType,
      'name': ?name,
      'networkName': networkName,
      'nicId': ?nicId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      ipv4AddressType: pulumi.decodeOptionalInput(
        map['ipv4AddressType'],
        pulumi.decodeString,
      ),
      ipv4Addresses: pulumi.decodeInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6AddressType: pulumi.decodeOptionalInput(
        map['ipv6AddressType'],
        pulumi.decodeString,
      ),
      ipv6Addresses: pulumi.decodeInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      macAddressType: pulumi.decodeOptionalInput(
        map['macAddressType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      nicId: pulumi.decodeOptionalInput(map['nicId'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
