// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_load_balancer_advanced_configuration.dart';

class const GetServiceLoadBalancer({
  /// Settings for Blue/Green deployment. See `advancedConfiguration` Block for details.
  required final pulumi.Input<List<GetServiceLoadBalancerAdvancedConfiguration>>
  advancedConfigurations,

  /// Name of the container to associate with the load balancer.
  required final pulumi.Input<String> containerName,

  /// Port on the container to associate with the load balancer.
  required final pulumi.Input<int> containerPort,

  /// Name of the load balancer.
  required final pulumi.Input<String> elbName,

  /// ARN of the target group to associate with the load balancer.
  required final pulumi.Input<String> targetGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedConfigurations':
          pulumi.Input.mapInputValue<
            List<GetServiceLoadBalancerAdvancedConfiguration>,
            List<Map<String, dynamic>>
          >(
            advancedConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceLoadBalancerAdvancedConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerName': containerName,
      'containerPort': containerPort,
      'elbName': elbName,
      'targetGroupArn': targetGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedConfigurations: pulumi.decodeInput(
        map['advancedConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceLoadBalancerAdvancedConfiguration.fromMap,
        ),
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
      elbName: pulumi.decodeInput(map['elbName'], pulumi.decodeString),
      targetGroupArn: pulumi.decodeInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
