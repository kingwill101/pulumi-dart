// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGatewayConnectionVpcDestination({
  /// CIDR ranges that every address the host resolves to must fall within.
  final pulumi.Input<List<String>?>? allowedIpCidrs,

  /// A host name or IP address that resolves only to private addresses.
  required final pulumi.Input<String> host,

  /// The destination port.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpCidrs': ?allowedIpCidrs,
      'host': host,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpCidrs: pulumi.decodeOptionalInput(
        map['allowedIpCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
