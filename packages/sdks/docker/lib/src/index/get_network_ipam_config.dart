// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkIpamConfig({
  /// Auxiliary IPv4 or IPv6 addresses used by Network driver
  final pulumi.Input<Map<String, String>?>? auxAddress,

  /// The IP address of the gateway
  final pulumi.Input<String?>? gateway,

  /// The ip range in CIDR form
  final pulumi.Input<String?>? ipRange,

  /// The subnet in CIDR form
  final pulumi.Input<String?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxAddress': ?auxAddress,
      'gateway': ?gateway,
      'ipRange': ?ipRange,
      'subnet': ?subnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxAddress: pulumi.decodeOptionalInput(
        map['auxAddress'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ipRange: pulumi.decodeOptionalInput(map['ipRange'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
    );
  }
}
