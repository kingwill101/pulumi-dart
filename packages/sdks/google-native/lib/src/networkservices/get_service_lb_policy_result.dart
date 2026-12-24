// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_lb_policy_auto_capacity_drain_response.dart';
import 'service_lb_policy_failover_config_response.dart';

/// Result data returned by getServiceLbPolicy.
class const GetServiceLbPolicyResult({
  /// Optional. Configuration to automatically move traffic away for unhealthy IG/NEG for the associated Backend Service.
  final ServiceLbPolicyAutoCapacityDrainResponse? autoCapacityDrain,

  /// The timestamp when this resource was created.
  final String? createTime,

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final String? description,

  /// Optional. Configuration related to health based failover.
  final ServiceLbPolicyFailoverConfigResponse? failoverConfig,

  /// Optional. Set of label tags associated with the ServiceLbPolicy resource.
  final Map<String, String>? labels,

  /// Optional. The type of load balancing algorithm to be used. The default behavior is WATERFALL_BY_REGION.
  final String? loadBalancingAlgorithm,

  /// Name of the ServiceLbPolicy resource. It matches pattern `projects/{project}/locations/{location}/serviceLbPolicies/{service_lb_policy_name}`.
  final String? name,

  /// The timestamp when this resource was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCapacityDrain': ?autoCapacityDrain?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'failoverConfig': ?failoverConfig?.toMap(),
      'labels': ?labels,
      'loadBalancingAlgorithm': ?loadBalancingAlgorithm,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCapacityDrain: pulumi.decodeNullableObject(
        map['autoCapacityDrain'],
        ServiceLbPolicyAutoCapacityDrainResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      failoverConfig: pulumi.decodeNullableObject(
        map['failoverConfig'],
        ServiceLbPolicyFailoverConfigResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancingAlgorithm: pulumi.decodeOptional(
        map['loadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
