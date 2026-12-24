// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceLoadBalancerAdvancedConfiguration({
  /// ARN of the alternate target group to use for Blue/Green deployments.
  required final pulumi.Input<String> alternateTargetGroupArn,

  /// ARN of the listener rule that routes production traffic.
  required final pulumi.Input<String> productionListenerRule,

  /// ARN of the IAM role that allows ECS to manage the target groups.
  required final pulumi.Input<String> roleArn,

  /// ARN of the listener rule that routes test traffic.
  required final pulumi.Input<String> testListenerRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateTargetGroupArn': alternateTargetGroupArn,
      'productionListenerRule': productionListenerRule,
      'roleArn': roleArn,
      'testListenerRule': testListenerRule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateTargetGroupArn: pulumi.decodeInput(
        map['alternateTargetGroupArn'],
        pulumi.decodeString,
      ),
      productionListenerRule: pulumi.decodeInput(
        map['productionListenerRule'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      testListenerRule: pulumi.decodeInput(
        map['testListenerRule'],
        pulumi.decodeString,
      ),
    );
  }
}
