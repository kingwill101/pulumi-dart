// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IpSetIpSetDescriptor({
  /// Type of the IP address - `IPV4` or `IPV6`.
  required final pulumi.Input<String> type,

  /// IPv4 or IPv6 address specified via CIDR notation. E.g., `192.0.2.44/32` or `1111:0000:0000:0000:0000:0000:0000:0000/64`.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
