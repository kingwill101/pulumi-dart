// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource names object for load balancer and related resources.
class const LoadBalancerResourceNamesResponse({
  /// The list of backend pool names. Currently, ACSS deploys only one backend pool and hence, size of this list should be 1
  final pulumi.Input<List<String>?>? backendPoolNames,

  /// The list of frontend IP configuration names. If provided as input, size of this list should be 2 for cs layer and should be 1 for database layer.
  final pulumi.Input<List<String>?>? frontendIpConfigurationNames,

  /// The list of health probe names. If provided as input, size of this list should be 2 for cs layer and should be 1 for database layer.
  final pulumi.Input<List<String>?>? healthProbeNames,

  /// The full resource name for load balancer. If this value is not provided, load balancer will be name as {ASCS/DB}-loadBalancer.
  final pulumi.Input<String?>? loadBalancerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolNames': ?backendPoolNames,
      'frontendIpConfigurationNames': ?frontendIpConfigurationNames,
      'healthProbeNames': ?healthProbeNames,
      'loadBalancerName': ?loadBalancerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolNames: pulumi.decodeOptionalInput(
        map['backendPoolNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      frontendIpConfigurationNames: pulumi.decodeOptionalInput(
        map['frontendIpConfigurationNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthProbeNames: pulumi.decodeOptionalInput(
        map['healthProbeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
    );
  }
}
