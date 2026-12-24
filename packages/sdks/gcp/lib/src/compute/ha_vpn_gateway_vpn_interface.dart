// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HaVpnGatewayVpnInterface({
  /// The numeric ID of this VPN gateway interface.
  final pulumi.Input<int?>? id,

  /// URL of the interconnect attachment resource. When the value
  /// of this field is present, the VPN Gateway will be used for
  /// IPsec-encrypted Cloud Interconnect; all Egress or Ingress
  /// traffic for this VPN Gateway interface will go through the
  /// specified interconnect attachment resource.
  /// Not currently available publicly.
  final pulumi.Input<String?>? interconnectAttachment,

  /// (Output)
  /// The external IP address for this VPN gateway interface.
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'interconnectAttachment': ?interconnectAttachment,
      'ipAddress': ?ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      interconnectAttachment: pulumi.decodeOptionalInput(
        map['interconnectAttachment'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
