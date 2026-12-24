// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of IPConfigurationBgpPeeringAddress.
class const IPConfigurationBgpPeeringAddress({
  /// The list of custom BGP peering addresses which belong to IP configuration.
  final pulumi.Input<List<String>?>? customBgpIpAddresses,

  /// The ID of IP configuration which belongs to gateway.
  final pulumi.Input<String?>? ipconfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customBgpIpAddresses': ?customBgpIpAddresses,
      'ipconfigurationId': ?ipconfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customBgpIpAddresses: pulumi.decodeOptionalInput(
        map['customBgpIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipconfigurationId: pulumi.decodeOptionalInput(
        map['ipconfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
