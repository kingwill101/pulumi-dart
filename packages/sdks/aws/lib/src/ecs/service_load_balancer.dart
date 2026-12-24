// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_load_balancer_advanced_configuration.dart';

class const ServiceLoadBalancer({
  /// Configuration block for Blue/Green deployment settings. Required when using `BLUE_GREEN` deployment strategy. See below.
  final pulumi.Input<ServiceLoadBalancerAdvancedConfiguration?>?
  advancedConfiguration,

  /// Name of the container to associate with the load balancer (as it appears in a container definition).
  required final pulumi.Input<String> containerName,

  /// Port on the container to associate with the load balancer.
  required final pulumi.Input<int> containerPort,

  /// Name of the ELB (Classic) to associate with the service. Required for ELB Classic.
  final pulumi.Input<String?>? elbName,

  /// ARN of the Load Balancer target group to associate with the service. Required for ALB/NLB.
  ///
  /// &gt; **Version note:** Multiple `loadBalancer` configuration block support was added in version 2.22.0 of the provider. This allows configuration of [ECS service support for multiple target groups](https://aws.amazon.com/about-aws/whats-new/2019/07/amazon-ecs-services-now-support-multiple-load-balancer-target-groups/).
  final pulumi.Input<String?>? targetGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLoadBalancerAdvancedConfiguration,
            Map<String, dynamic>
          >(advancedConfiguration, (value) => value.toMap()),
      'containerName': containerName,
      'containerPort': containerPort,
      'elbName': ?elbName,
      'targetGroupArn': ?targetGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedConfiguration: pulumi.decodeOptionalObjectInput(
        map['advancedConfiguration'],
        ServiceLoadBalancerAdvancedConfiguration.fromMap,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
      elbName: pulumi.decodeOptionalInput(map['elbName'], pulumi.decodeString),
      targetGroupArn: pulumi.decodeOptionalInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
