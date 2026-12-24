// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_load_balancer_metal_lb_config_load_balancer_node_pool_config_node_pool_config.dart';

class const BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfig({
  /// The generic configuration for a node pool running a load balancer.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfigNodePoolConfig?
  >?
  nodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfigNodePoolConfig,
            Map<String, dynamic>
          >(nodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolConfig: pulumi.decodeOptionalObjectInput(
        map['nodePoolConfig'],
        BareMetalClusterLoadBalancerMetalLbConfigLoadBalancerNodePoolConfigNodePoolConfig
            .fromMap,
      ),
    );
  }
}
