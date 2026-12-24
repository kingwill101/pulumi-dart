// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerIpamPool({
  required final pulumi.Input<String> ipv4IpamPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4IpamPoolId': ipv4IpamPoolId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4IpamPoolId: pulumi.decodeInput(
        map['ipv4IpamPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
