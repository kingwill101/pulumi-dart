// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_bgp_lb_config_response.dart';
import 'bare_metal_manual_lb_config_response.dart';
import 'bare_metal_metal_lb_config_response.dart';
import 'bare_metal_port_config_response.dart';
import 'bare_metal_vip_config_response.dart';

/// Specifies the load balancer configuration.
class const BareMetalLoadBalancerConfigResponse({
  /// Configuration for BGP typed load balancers. When set network_config.advanced_networking is automatically set to true.
  required final pulumi.Input<BareMetalBgpLbConfigResponse> bgpLbConfig,

  /// Manually configured load balancers.
  required final pulumi.Input<BareMetalManualLbConfigResponse> manualLbConfig,

  /// Configuration for MetalLB load balancers.
  required final pulumi.Input<BareMetalMetalLbConfigResponse> metalLbConfig,

  /// Configures the ports that the load balancer will listen on.
  required final pulumi.Input<BareMetalPortConfigResponse> portConfig,

  /// The VIPs used by the load balancer.
  required final pulumi.Input<BareMetalVipConfigResponse> vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpLbConfig':
          pulumi.Input.mapInputValue<
            BareMetalBgpLbConfigResponse,
            Map<String, dynamic>
          >(bgpLbConfig, (value) => value.toMap()),
      'manualLbConfig':
          pulumi.Input.mapInputValue<
            BareMetalManualLbConfigResponse,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          pulumi.Input.mapInputValue<
            BareMetalMetalLbConfigResponse,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'portConfig':
          pulumi.Input.mapInputValue<
            BareMetalPortConfigResponse,
            Map<String, dynamic>
          >(portConfig, (value) => value.toMap()),
      'vipConfig':
          pulumi.Input.mapInputValue<
            BareMetalVipConfigResponse,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpLbConfig: pulumi.decodeObjectInput(
        map['bgpLbConfig'],
        BareMetalBgpLbConfigResponse.fromMap,
      ),
      manualLbConfig: pulumi.decodeObjectInput(
        map['manualLbConfig'],
        BareMetalManualLbConfigResponse.fromMap,
      ),
      metalLbConfig: pulumi.decodeObjectInput(
        map['metalLbConfig'],
        BareMetalMetalLbConfigResponse.fromMap,
      ),
      portConfig: pulumi.decodeObjectInput(
        map['portConfig'],
        BareMetalPortConfigResponse.fromMap,
      ),
      vipConfig: pulumi.decodeObjectInput(
        map['vipConfig'],
        BareMetalVipConfigResponse.fromMap,
      ),
    );
  }
}
