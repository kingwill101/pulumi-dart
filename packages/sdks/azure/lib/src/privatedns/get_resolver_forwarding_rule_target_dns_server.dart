// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResolverForwardingRuleTargetDnsServer({
  /// The DNS server IP address.
  required final pulumi.Input<String> ipAddress,

  /// The DNS server port.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
