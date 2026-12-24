// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeIp({
  /// An IPv4 or IPv6 CIDR block.
  required final pulumi.Input<String> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ip: pulumi.decodeInput(map['ip'], pulumi.decodeString));
  }
}
