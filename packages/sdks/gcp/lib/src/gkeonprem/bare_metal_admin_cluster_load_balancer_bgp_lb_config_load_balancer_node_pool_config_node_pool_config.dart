// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config_load_balancer_node_pool_config_node_pool_config_kubelet_config.dart';
import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config_load_balancer_node_pool_config_node_pool_config_node_config.dart';
import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config_load_balancer_node_pool_config_node_pool_config_taint.dart';

class const BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfig({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigKubeletConfig?
  >?
  kubeletConfig,

  /// The labels assigned to nodes of this node pool.
  /// An object containing a list of key/value pairs.
  /// Example:
  /// { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigNodeConfig
    >?
  >?
  nodeConfigs,

  /// The available Operating Systems to be run in a Node.
  final pulumi.Input<String?>? operatingSystem,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigTaint
    >?
  >?
  taints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeletConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigKubeletConfig,
            Map<String, dynamic>
          >(kubeletConfig, (value) => value.toMap()),
      'labels': ?labels,
      'nodeConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigNodeConfig
            >,
            List<Map<String, dynamic>>
          >(
            nodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operatingSystem': ?operatingSystem,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigTaint
            >,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeletConfig: pulumi.decodeOptionalObjectInput(
        map['kubeletConfig'],
        BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigKubeletConfig
            .fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodeConfigs: pulumi.decodeOptionalInput(
        map['nodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigNodeConfig
              .fromMap,
        ),
      ),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigTaint
              .fromMap,
        ),
      ),
    );
  }
}
