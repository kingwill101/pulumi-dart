// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerFirewall({
  /// the rules for ALLOWING traffic to the LB (strings in the form: 'ip:1.2.3.4' or 'cidr:1.2.0.0/16')
  required final pulumi.Input<List<String>> allows,

  /// the rules for DENYING traffic to the LB (strings in the form: 'ip:1.2.3.4' or 'cidr:1.2.0.0/16')
  required final pulumi.Input<List<String>> denies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allows': allows, 'denies': denies};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allows: pulumi.decodeInput(
        map['allows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      denies: pulumi.decodeInput(
        map['denies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
