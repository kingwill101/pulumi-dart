// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_load_balancer_address_pool_response.dart';
import 'bare_metal_load_balancer_node_pool_config_response.dart';

/// Represents configuration parameters for a MetalLB load balancer.
class const BareMetalMetalLbConfigResponse({
  /// AddressPools is a list of non-overlapping IP pools used by load balancer typed services. All addresses must be routable to load balancer nodes. IngressVIP must be included in the pools.
  required final pulumi.Input<List<BareMetalLoadBalancerAddressPoolResponse>>
  addressPools,

  /// Specifies the node pool running the load balancer. L2 connectivity is required among nodes in this pool. If missing, the control plane node pool is used as the load balancer pool.
  required final pulumi.Input<BareMetalLoadBalancerNodePoolConfigResponse>
  loadBalancerNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          pulumi.Input.mapInputValue<
            List<BareMetalLoadBalancerAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalLoadBalancerAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalLoadBalancerNodePoolConfigResponse,
            Map<String, dynamic>
          >(loadBalancerNodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPools: pulumi.decodeInput(
        map['addressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalLoadBalancerAddressPoolResponse.fromMap,
        ),
      ),
      loadBalancerNodePoolConfig: pulumi.decodeObjectInput(
        map['loadBalancerNodePoolConfig'],
        BareMetalLoadBalancerNodePoolConfigResponse.fromMap,
      ),
    );
  }
}
