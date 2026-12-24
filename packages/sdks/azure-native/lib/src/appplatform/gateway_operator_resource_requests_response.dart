// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the Spring Cloud Gateway Operator.
class const GatewayOperatorResourceRequestsResponse({
  /// Cpu allocated to each Spring Cloud Gateway Operator instance.
  required final pulumi.Input<String> cpu,

  /// Instance count of the Spring Cloud Gateway Operator.
  required final pulumi.Input<int> instanceCount,

  /// Memory allocated to each Spring Cloud Gateway Operator instance.
  required final pulumi.Input<String> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'instanceCount': instanceCount,
      'memory': memory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeString),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
    );
  }
}
