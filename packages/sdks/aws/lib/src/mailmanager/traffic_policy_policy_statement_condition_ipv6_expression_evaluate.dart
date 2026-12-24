// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrafficPolicyPolicyStatementConditionIpv6ExpressionEvaluate({
  required final pulumi.Input<String> attribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attribute': attribute};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
    );
  }
}
