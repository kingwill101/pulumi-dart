// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_load_balancer_metal_lb_config_address_pool.dart';
import 'bare_metal_cluster_load_balancer_metal_lb_config_load_balancer_node_pool_config.dart';

class const BareMetalClusterLoadBalancerMetalLbConfig({
  /// AddressPools is a list of non-overlapping IP pools used by load balancer
  /// typed services. All addresses must be routable to load balancer nodes.
  /// IngressVIP must be included in the pools.
  /// Structure is documented below.
  required final pulumi.Input<
    List<BareMetalClusterLoadBalancerMetalLbConfigAddressPool>
  >
  addressPools,

  /// Specifies the load balancer's node pool configuration.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfig?
  >?
  loadBalancerNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          pulumi.Input.mapInputValue<
            List<BareMetalClusterLoadBalancerMetalLbConfigAddressPool>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalClusterLoadBalancerMetalLbConfigAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNodePoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfig,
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
          BareMetalClusterLoadBalancerMetalLbConfigAddressPool.fromMap,
        ),
      ),
      loadBalancerNodePoolConfig: pulumi.decodeOptionalObjectInput(
        map['loadBalancerNodePoolConfig'],
        BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfig
            .fromMap,
      ),
    );
  }
}
