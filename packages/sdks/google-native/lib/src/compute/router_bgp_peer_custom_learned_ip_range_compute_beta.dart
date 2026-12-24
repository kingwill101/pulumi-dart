// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouterBgpPeerCustomLearnedIpRangeComputeBeta({
  /// The custom learned route IP address range. Must be a valid CIDR-formatted prefix. If an IP address is provided without a subnet mask, it is interpreted as, for IPv4, a `/32` singular IP address range, and, for IPv6, `/128`.
  final pulumi.Input<String?>? range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'range': ?range};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      range: pulumi.decodeOptionalInput(map['range'], pulumi.decodeString),
    );
  }
}
