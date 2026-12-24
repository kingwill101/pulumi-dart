// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerHealthCheck({
  required final pulumi.Input<int> healthyThreshold,
  required final pulumi.Input<int> interval,
  required final pulumi.Input<String> target,
  required final pulumi.Input<int> timeout,
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthyThreshold': healthyThreshold,
      'interval': interval,
      'target': target,
      'timeout': timeout,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthyThreshold: pulumi.decodeInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
