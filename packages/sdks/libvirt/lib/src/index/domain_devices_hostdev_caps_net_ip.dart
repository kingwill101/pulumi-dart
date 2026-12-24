// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevCapsNetIp({
  /// Sets the specific IP address assigned to the host device within the network configuration.
  final pulumi.Input<String?>? address,

  /// Defines the address family (IPv4 or IPv6) for the IP configuration of the host device.
  final pulumi.Input<String?>? family,

  /// Specifies the prefix length for the IP address of the host device, determining the subnet.
  final pulumi.Input<double?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'family': ?family,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeNumber),
    );
  }
}
