// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskSetLoadBalancer({
  /// Name of the container to associate with the load balancer (as it appears in a container definition).
  required final pulumi.Input<String> containerName,

  /// Port on the container to associate with the load balancer. Defaults to `0` if not specified.
  final pulumi.Input<int?>? containerPort,

  /// Name of the ELB (Classic) to associate with the service.
  final pulumi.Input<String?>? loadBalancerName,

  /// ARN of the Load Balancer target group to associate with the service.
  ///
  /// &gt; **Note:** Specifying multiple `loadBalancer` configurations is still not supported by AWS for ECS task set.
  final pulumi.Input<String?>? targetGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'containerPort': ?containerPort,
      'loadBalancerName': ?loadBalancerName,
      'targetGroupArn': ?targetGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      targetGroupArn: pulumi.decodeOptionalInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
