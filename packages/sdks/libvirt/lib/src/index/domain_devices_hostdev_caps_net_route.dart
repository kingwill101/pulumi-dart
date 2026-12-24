// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevCapsNetRoute({
  /// Sets the destination address for the routing configuration of the host device.
  final pulumi.Input<String?>? address,

  /// Specifies the address family for the routing capabilities (IPv4 or IPv6) of the host device.
  final pulumi.Input<String?>? family,

  /// Configures the gateway address for the routing capability associated with the host device.
  final pulumi.Input<String?>? gateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'family': ?family,
      'gateway': ?gateway,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
    );
  }
}
