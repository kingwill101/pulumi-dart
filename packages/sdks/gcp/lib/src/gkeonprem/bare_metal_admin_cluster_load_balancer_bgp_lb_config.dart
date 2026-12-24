// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config_address_pool.dart';
import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config_bgp_peer_config.dart';
import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config_load_balancer_node_pool_config.dart';

class const BareMetalAdminClusterLoadBalancerBgpLbConfig({
  /// a list of non-overlapping IP pools used
  /// by load balancer typed services.
  /// Structure is documented below.
  final pulumi.Input<
    List<BareMetalAdminClusterLoadBalancerBgpLbConfigAddressPool>?
  >?
  addressPools,

  /// BGP autonomous system number (ASN) of the cluster.
  final pulumi.Input<int?>? asn,

  /// BGP autonomous system number (ASN) of the cluster.
  /// Structure is documented below.
  final pulumi.Input<
    List<BareMetalAdminClusterLoadBalancerBgpLbConfigBgpPeerConfig>?
  >?
  bgpPeerConfigs,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfig?
  >?
  loadBalancerNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalAdminClusterLoadBalancerBgpLbConfigAddressPool>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminClusterLoadBalancerBgpLbConfigAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'asn': ?asn,
      'bgpPeerConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalAdminClusterLoadBalancerBgpLbConfigBgpPeerConfig>,
            List<Map<String, dynamic>>
          >(
            bgpPeerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminClusterLoadBalancerBgpLbConfigBgpPeerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNodePoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfig,
            Map<String, dynamic>
          >(loadBalancerNodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPools: pulumi.decodeOptionalInput(
        map['addressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminClusterLoadBalancerBgpLbConfigAddressPool.fromMap,
        ),
      ),
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      bgpPeerConfigs: pulumi.decodeOptionalInput(
        map['bgpPeerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminClusterLoadBalancerBgpLbConfigBgpPeerConfig.fromMap,
        ),
      ),
      loadBalancerNodePoolConfig: pulumi.decodeOptionalObjectInput(
        map['loadBalancerNodePoolConfig'],
        BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfig
            .fromMap,
      ),
    );
  }
}
