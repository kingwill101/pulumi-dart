// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_load_balancer_bgp_lb_config.dart';
import 'bare_metal_cluster_load_balancer_manual_lb_config.dart';
import 'bare_metal_cluster_load_balancer_metal_lb_config.dart';
import 'bare_metal_cluster_load_balancer_port_config.dart';
import 'bare_metal_cluster_load_balancer_vip_config.dart';

class const BareMetalClusterLoadBalancer({
  /// Configuration for BGP typed load balancers.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterLoadBalancerBgpLbConfig?>? bgpLbConfig,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterLoadBalancerManualLbConfig?>?
  manualLbConfig,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterLoadBalancerMetalLbConfig?>? metalLbConfig,

  /// Specifies the load balancer ports.
  /// Structure is documented below.
  required final pulumi.Input<BareMetalClusterLoadBalancerPortConfig>
  portConfig,

  /// Specified the Bare Metal Load Balancer Config
  /// Structure is documented below.
  required final pulumi.Input<BareMetalClusterLoadBalancerVipConfig> vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterLoadBalancerBgpLbConfig,
            Map<String, dynamic>
          >(bgpLbConfig, (value) => value.toMap()),
      'manualLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterLoadBalancerManualLbConfig,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterLoadBalancerMetalLbConfig,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'portConfig':
          pulumi.Input.mapInputValue<
            BareMetalClusterLoadBalancerPortConfig,
            Map<String, dynamic>
          >(portConfig, (value) => value.toMap()),
      'vipConfig':
          pulumi.Input.mapInputValue<
            BareMetalClusterLoadBalancerVipConfig,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpLbConfig: pulumi.decodeOptionalObjectInput(
        map['bgpLbConfig'],
        BareMetalClusterLoadBalancerBgpLbConfig.fromMap,
      ),
      manualLbConfig: pulumi.decodeOptionalObjectInput(
        map['manualLbConfig'],
        BareMetalClusterLoadBalancerManualLbConfig.fromMap,
      ),
      metalLbConfig: pulumi.decodeOptionalObjectInput(
        map['metalLbConfig'],
        BareMetalClusterLoadBalancerMetalLbConfig.fromMap,
      ),
      portConfig: pulumi.decodeObjectInput(
        map['portConfig'],
        BareMetalClusterLoadBalancerPortConfig.fromMap,
      ),
      vipConfig: pulumi.decodeObjectInput(
        map['vipConfig'],
        BareMetalClusterLoadBalancerVipConfig.fromMap,
      ),
    );
  }
}
