// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsL4override({
  /// Defines the IPv4 or IPv6 address.
  required final pulumi.Input<String> ip,

  /// Defines a port number to use for TCP/UDP overrides.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ip, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
