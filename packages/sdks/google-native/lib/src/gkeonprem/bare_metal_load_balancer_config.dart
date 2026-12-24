// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_bgp_lb_config.dart';
import 'bare_metal_manual_lb_config.dart';
import 'bare_metal_metal_lb_config.dart';
import 'bare_metal_port_config.dart';
import 'bare_metal_vip_config.dart';

/// Specifies the load balancer configuration.
class const BareMetalLoadBalancerConfig({
  /// Configuration for BGP typed load balancers. When set network_config.advanced_networking is automatically set to true.
  final pulumi.Input<BareMetalBgpLbConfig?>? bgpLbConfig,

  /// Manually configured load balancers.
  final pulumi.Input<BareMetalManualLbConfig?>? manualLbConfig,

  /// Configuration for MetalLB load balancers.
  final pulumi.Input<BareMetalMetalLbConfig?>? metalLbConfig,

  /// Configures the ports that the load balancer will listen on.
  final pulumi.Input<BareMetalPortConfig?>? portConfig,

  /// The VIPs used by the load balancer.
  final pulumi.Input<BareMetalVipConfig?>? vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalBgpLbConfig,
            Map<String, dynamic>
          >(bgpLbConfig, (value) => value.toMap()),
      'manualLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalManualLbConfig,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalMetalLbConfig,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'portConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalPortConfig,
            Map<String, dynamic>
          >(portConfig, (value) => value.toMap()),
      'vipConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalVipConfig,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpLbConfig: pulumi.decodeOptionalObjectInput(
        map['bgpLbConfig'],
        BareMetalBgpLbConfig.fromMap,
      ),
      manualLbConfig: pulumi.decodeOptionalObjectInput(
        map['manualLbConfig'],
        BareMetalManualLbConfig.fromMap,
      ),
      metalLbConfig: pulumi.decodeOptionalObjectInput(
        map['metalLbConfig'],
        BareMetalMetalLbConfig.fromMap,
      ),
      portConfig: pulumi.decodeOptionalObjectInput(
        map['portConfig'],
        BareMetalPortConfig.fromMap,
      ),
      vipConfig: pulumi.decodeOptionalObjectInput(
        map['vipConfig'],
        BareMetalVipConfig.fromMap,
      ),
    );
  }
}
