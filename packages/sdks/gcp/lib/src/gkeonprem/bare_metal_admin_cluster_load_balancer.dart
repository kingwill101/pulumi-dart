// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_load_balancer_bgp_lb_config.dart';
import 'bare_metal_admin_cluster_load_balancer_manual_lb_config.dart';
import 'bare_metal_admin_cluster_load_balancer_port_config.dart';
import 'bare_metal_admin_cluster_load_balancer_vip_config.dart';

class const BareMetalAdminClusterLoadBalancer({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterLoadBalancerBgpLbConfig?>?
  bgpLbConfig,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterLoadBalancerManualLbConfig?>?
  manualLbConfig,

  /// Specifies the load balancer ports.
  /// Structure is documented below.
  required final pulumi.Input<BareMetalAdminClusterLoadBalancerPortConfig>
  portConfig,

  /// Specified the Bare Metal Load Balancer Config
  /// Structure is documented below.
  required final pulumi.Input<BareMetalAdminClusterLoadBalancerVipConfig>
  vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterLoadBalancerBgpLbConfig,
            Map<String, dynamic>
          >(bgpLbConfig, (value) => value.toMap()),
      'manualLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterLoadBalancerManualLbConfig,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'portConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminClusterLoadBalancerPortConfig,
            Map<String, dynamic>
          >(portConfig, (value) => value.toMap()),
      'vipConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminClusterLoadBalancerVipConfig,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpLbConfig: pulumi.decodeOptionalObjectInput(
        map['bgpLbConfig'],
        BareMetalAdminClusterLoadBalancerBgpLbConfig.fromMap,
      ),
      manualLbConfig: pulumi.decodeOptionalObjectInput(
        map['manualLbConfig'],
        BareMetalAdminClusterLoadBalancerManualLbConfig.fromMap,
      ),
      portConfig: pulumi.decodeObjectInput(
        map['portConfig'],
        BareMetalAdminClusterLoadBalancerPortConfig.fromMap,
      ),
      vipConfig: pulumi.decodeObjectInput(
        map['vipConfig'],
        BareMetalAdminClusterLoadBalancerVipConfig.fromMap,
      ),
    );
  }
}
