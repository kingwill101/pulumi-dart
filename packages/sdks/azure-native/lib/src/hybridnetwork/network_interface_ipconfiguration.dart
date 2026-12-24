// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network interface IP configuration properties.
class const NetworkInterfaceIPConfiguration({
  /// The list of DNS servers IP addresses.
  final pulumi.Input<List<String>?>? dnsServers,

  /// The value of the gateway.
  final pulumi.Input<String?>? gateway,

  /// The value of the IP address.
  final pulumi.Input<String?>? ipAddress,

  /// IP address allocation method.
  final pulumi.Input<dynamic>? ipAllocationMethod,

  /// IP address version.
  final pulumi.Input<dynamic>? ipVersion,

  /// The value of the subnet.
  final pulumi.Input<String?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'ipAddress': ?ipAddress,
      'ipAllocationMethod': ?ipAllocationMethod,
      'ipVersion': ?ipVersion,
      'subnet': ?subnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAllocationMethod: pulumi.decodeOptionalInput(
        map['ipAllocationMethod'],
        (value) => value,
      ),
      ipVersion: pulumi.decodeOptionalInput(map['ipVersion'], (value) => value),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
    );
  }
}
