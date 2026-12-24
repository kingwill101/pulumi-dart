// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_response_networkmanagement_v1beta1.dart';

/// For display only. Metadata associated with a load balancer.
class const LoadBalancerInfoResponseNetworkmanagementV1beta1({
  /// Type of load balancer's backend configuration.
  required final pulumi.Input<String> backendType,

  /// Backend configuration URI.
  required final pulumi.Input<String> backendUri,

  /// Information for the loadbalancer backends.
  required final pulumi.Input<
    List<LoadBalancerBackendResponseNetworkmanagementV1beta1>
  >
  backends,

  /// URI of the health check for the load balancer. Deprecated and no longer populated as different load balancer backends might have different health checks.
  required final pulumi.Input<String> healthCheckUri,

  /// Type of the load balancer.
  required final pulumi.Input<String> loadBalancerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendType': backendType,
      'backendUri': backendUri,
      'backends':
          pulumi.Input.mapInputValue<
            List<LoadBalancerBackendResponseNetworkmanagementV1beta1>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendResponseNetworkmanagementV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthCheckUri': healthCheckUri,
      'loadBalancerType': loadBalancerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendType: pulumi.decodeInput(map['backendType'], pulumi.decodeString),
      backendUri: pulumi.decodeInput(map['backendUri'], pulumi.decodeString),
      backends: pulumi.decodeInput(
        map['backends'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerBackendResponseNetworkmanagementV1beta1.fromMap,
        ),
      ),
      healthCheckUri: pulumi.decodeInput(
        map['healthCheckUri'],
        pulumi.decodeString,
      ),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
    );
  }
}
