// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendAddressPoolTunnelInterface({
  /// The unique identifier of this Gateway Load Balancer Tunnel Interface.
  required final pulumi.Input<int> identifier,

  /// The port number that this Gateway Load Balancer Tunnel Interface listens to.
  required final pulumi.Input<int> port,

  /// The protocol used for this Gateway Load Balancer Tunnel Interface. Possible values are `None`, `Native` and `VXLAN`.
  required final pulumi.Input<String> protocol,

  /// The traffic type of this Gateway Load Balancer Tunnel Interface. Possible values are `None`, `Internal` and `External`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': identifier,
      'port': port,
      'protocol': protocol,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeInt),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
