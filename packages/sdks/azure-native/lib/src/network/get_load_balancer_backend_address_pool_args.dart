// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_load_balancer_backend_address_pool_args_doc}
/// Arguments for getLoadBalancerBackendAddressPool.
/// {@endtemplate}
/// {@macro pulumi_network_get_load_balancer_backend_address_pool_args_doc}
class const GetLoadBalancerBackendAddressPoolArgs({
  /// The name of the backend address pool.
  required final pulumi.Input<String> backendAddressPoolName,

  /// The name of the load balancer.
  required final pulumi.Input<String> loadBalancerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolName': backendAddressPoolName,
      'loadBalancerName': loadBalancerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolName: pulumi.decodeInput(
        map['backendAddressPoolName'],
        pulumi.decodeString,
      ),
      loadBalancerName: pulumi.decodeInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
