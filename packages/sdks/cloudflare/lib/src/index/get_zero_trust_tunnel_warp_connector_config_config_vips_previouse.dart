// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse({
  /// Virtual IP address (IPv4 or IPv6).
  required final pulumi.Input<String> address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': address};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
    );
  }
}
