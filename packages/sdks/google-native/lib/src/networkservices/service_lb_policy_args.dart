// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_lb_policy_auto_capacity_drain.dart';
import 'service_lb_policy_failover_config.dart';
import 'service_lb_policy_load_balancing_algorithm.dart';

/// {@template pulumi_networkservices_v1beta1_service_lb_policy_args_doc}
/// The set of arguments for ServiceLbPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1beta1_service_lb_policy_args_doc}
class const ServiceLbPolicyArgs({
  /// Optional. Configuration to automatically move traffic away for unhealthy IG/NEG for the associated Backend Service.
  final pulumi.Input<ServiceLbPolicyAutoCapacityDrain?>? autoCapacityDrain,

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Configuration related to health based failover.
  final pulumi.Input<ServiceLbPolicyFailoverConfig?>? failoverConfig,

  /// Optional. Set of label tags associated with the ServiceLbPolicy resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. The type of load balancing algorithm to be used. The default behavior is WATERFALL_BY_REGION.
  final pulumi.Input<ServiceLbPolicyLoadBalancingAlgorithm?>?
  loadBalancingAlgorithm,
  final pulumi.Input<String?>? location,

  /// Name of the ServiceLbPolicy resource. It matches pattern `projects/{project}/locations/{location}/serviceLbPolicies/{service_lb_policy_name}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Required. Short name of the ServiceLbPolicy resource to be created. E.g. for resource name `projects/{project}/locations/{location}/serviceLbPolicies/{service_lb_policy_name}`. the id is value of {service_lb_policy_name}
  required final pulumi.Input<String> serviceLbPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCapacityDrain':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLbPolicyAutoCapacityDrain,
            Map<String, dynamic>
          >(autoCapacityDrain, (value) => value.toMap()),
      'description': ?description,
      'failoverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLbPolicyFailoverConfig,
            Map<String, dynamic>
          >(failoverConfig, (value) => value.toMap()),
      'labels': ?labels,
      'loadBalancingAlgorithm':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLbPolicyLoadBalancingAlgorithm,
            String
          >(loadBalancingAlgorithm, (value) => value.wireValue),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serviceLbPolicyId': serviceLbPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCapacityDrain: pulumi.decodeOptionalObjectInput(
        map['autoCapacityDrain'],
        ServiceLbPolicyAutoCapacityDrain.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      failoverConfig: pulumi.decodeOptionalObjectInput(
        map['failoverConfig'],
        ServiceLbPolicyFailoverConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancingAlgorithm: pulumi.decodeEnumOptionalInput(
        map['loadBalancingAlgorithm'],
        ServiceLbPolicyLoadBalancingAlgorithm.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceLbPolicyId: pulumi.decodeInput(
        map['serviceLbPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
