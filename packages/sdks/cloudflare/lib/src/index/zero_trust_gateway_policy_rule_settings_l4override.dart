// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyRuleSettingsL4override({
  /// Defines the IPv4 or IPv6 address.
  final pulumi.Input<String?>? ip,

  /// Defines a port number to use for TCP/UDP overrides.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ?ip, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
