// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_awsconnector_get_elastic_load_balancing_v2_load_balancer_args_doc}
/// Arguments for getElasticLoadBalancingV2LoadBalancer.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_get_elastic_load_balancing_v2_load_balancer_args_doc}
class const GetElasticLoadBalancingV2LoadBalancerArgs({
  /// Name of ElasticLoadBalancingV2LoadBalancer
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
