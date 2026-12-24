// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGatewayConnectionVpcDestination({
  /// CIDR ranges that every address the host resolves to must fall within
  required final pulumi.Input<List<String>> allowedIpCidrs,

  /// Host name or IP address that resolves only to private addresses
  required final pulumi.Input<String> host,

  /// Destination port
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpCidrs': allowedIpCidrs,
      'host': host,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpCidrs: pulumi.decodeInput(
        map['allowedIpCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
