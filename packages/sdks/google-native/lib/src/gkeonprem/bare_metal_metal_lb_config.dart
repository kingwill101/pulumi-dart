// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_load_balancer_address_pool.dart';
import 'bare_metal_load_balancer_node_pool_config.dart';

/// Represents configuration parameters for a MetalLB load balancer.
class const BareMetalMetalLbConfig({
  /// AddressPools is a list of non-overlapping IP pools used by load balancer typed services. All addresses must be routable to load balancer nodes. IngressVIP must be included in the pools.
  required final pulumi.Input<List<BareMetalLoadBalancerAddressPool>>
  addressPools,

  /// Specifies the node pool running the load balancer. L2 connectivity is required among nodes in this pool. If missing, the control plane node pool is used as the load balancer pool.
  final pulumi.Input<BareMetalLoadBalancerNodePoolConfig?>?
  loadBalancerNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          pulumi.Input.mapInputValue<
            List<BareMetalLoadBalancerAddressPool>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalLoadBalancerAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNodePoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalLoadBalancerNodePoolConfig,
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
          BareMetalLoadBalancerAddressPool.fromMap,
        ),
      ),
      loadBalancerNodePoolConfig: pulumi.decodeOptionalObjectInput(
        map['loadBalancerNodePoolConfig'],
        BareMetalLoadBalancerNodePoolConfig.fromMap,
      ),
    );
  }
}
