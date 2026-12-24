// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of IPConfigurationBgpPeeringAddress.
class const IPConfigurationBgpPeeringAddressResponse({
  /// The list of custom BGP peering addresses which belong to IP configuration.
  final pulumi.Input<List<String>?>? customBgpIpAddresses,

  /// The list of default BGP peering addresses which belong to IP configuration.
  required final pulumi.Input<List<String>> defaultBgpIpAddresses,

  /// The ID of IP configuration which belongs to gateway.
  final pulumi.Input<String?>? ipconfigurationId,

  /// The list of tunnel public IP addresses which belong to IP configuration.
  required final pulumi.Input<List<String>> tunnelIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customBgpIpAddresses': ?customBgpIpAddresses,
      'defaultBgpIpAddresses': defaultBgpIpAddresses,
      'ipconfigurationId': ?ipconfigurationId,
      'tunnelIpAddresses': tunnelIpAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customBgpIpAddresses: pulumi.decodeOptionalInput(
        map['customBgpIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultBgpIpAddresses: pulumi.decodeInput(
        map['defaultBgpIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipconfigurationId: pulumi.decodeOptionalInput(
        map['ipconfigurationId'],
        pulumi.decodeString,
      ),
      tunnelIpAddresses: pulumi.decodeInput(
        map['tunnelIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
