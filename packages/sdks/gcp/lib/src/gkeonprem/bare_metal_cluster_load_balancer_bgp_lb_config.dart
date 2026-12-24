// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_load_balancer_bgp_lb_config_address_pool.dart';
import 'bare_metal_cluster_load_balancer_bgp_lb_config_bgp_peer_config.dart';
import 'bare_metal_cluster_load_balancer_bgp_lb_config_load_balancer_node_pool_config.dart';

class const BareMetalClusterLoadBalancerBgpLbConfig({
  /// AddressPools is a list of non-overlapping IP pools used by load balancer
  /// typed services. All addresses must be routable to load balancer nodes.
  /// IngressVIP must be included in the pools.
  /// Structure is documented below.
  required final pulumi.Input<
    List<BareMetalClusterLoadBalancerBgpLbConfigAddressPool>
  >
  addressPools,

  /// BGP autonomous system number (ASN) of the cluster.
  /// This field can be updated after cluster creation.
  required final pulumi.Input<int> asn,

  /// The list of BGP peers that the cluster will connect to.
  /// At least one peer must be configured for each control plane node.
  /// Control plane nodes will connect to these peers to advertise the control
  /// plane VIP. The Services load balancer also uses these peers by default.
  /// This field can be updated after cluster creation.
  /// Structure is documented below.
  required final pulumi.Input<
    List<BareMetalClusterLoadBalancerBgpLbConfigBgpPeerConfig>
  >
  bgpPeerConfigs,

  /// Specifies the node pool running data plane load balancing. L2 connectivity
  /// is required among nodes in this pool. If missing, the control plane node
  /// pool is used for data plane load balancing.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfig?
  >?
  loadBalancerNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          pulumi.Input.mapInputValue<
            List<BareMetalClusterLoadBalancerBgpLbConfigAddressPool>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalClusterLoadBalancerBgpLbConfigAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'asn': asn,
      'bgpPeerConfigs':
          pulumi.Input.mapInputValue<
            List<BareMetalClusterLoadBalancerBgpLbConfigBgpPeerConfig>,
            List<Map<String, dynamic>>
          >(
            bgpPeerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalClusterLoadBalancerBgpLbConfigBgpPeerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNodePoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfig,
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
          BareMetalClusterLoadBalancerBgpLbConfigAddressPool.fromMap,
        ),
      ),
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      bgpPeerConfigs: pulumi.decodeInput(
        map['bgpPeerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalClusterLoadBalancerBgpLbConfigBgpPeerConfig.fromMap,
        ),
      ),
      loadBalancerNodePoolConfig: pulumi.decodeOptionalObjectInput(
        map['loadBalancerNodePoolConfig'],
        BareMetalClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfig
            .fromMap,
      ),
    );
  }
}
