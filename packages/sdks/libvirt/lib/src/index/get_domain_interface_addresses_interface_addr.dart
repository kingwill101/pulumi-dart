// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainInterfaceAddressesInterfaceAddr({
  /// IP address.
  required final pulumi.Input<String> addr,

  /// Network prefix length (e.g., 24 for 255.255.255.0).
  required final pulumi.Input<double> prefix,

  /// Address type: `ipv4` or `ipv6`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addr': addr, 'prefix': prefix, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addr: pulumi.decodeInput(map['addr'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
