// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_manual_lb_config_response.dart';
import 'bare_metal_admin_port_config_response.dart';
import 'bare_metal_admin_vip_config_response.dart';

/// BareMetalAdminLoadBalancerConfig specifies the load balancer configuration.
class const BareMetalAdminLoadBalancerConfigResponse({
  /// Manually configured load balancers.
  required final pulumi.Input<BareMetalAdminManualLbConfigResponse>
  manualLbConfig,

  /// Configures the ports that the load balancer will listen on.
  required final pulumi.Input<BareMetalAdminPortConfigResponse> portConfig,

  /// The VIPs used by the load balancer.
  required final pulumi.Input<BareMetalAdminVipConfigResponse> vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualLbConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminManualLbConfigResponse,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'portConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminPortConfigResponse,
            Map<String, dynamic>
          >(portConfig, (value) => value.toMap()),
      'vipConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminVipConfigResponse,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manualLbConfig: pulumi.decodeObjectInput(
        map['manualLbConfig'],
        BareMetalAdminManualLbConfigResponse.fromMap,
      ),
      portConfig: pulumi.decodeObjectInput(
        map['portConfig'],
        BareMetalAdminPortConfigResponse.fromMap,
      ),
      vipConfig: pulumi.decodeObjectInput(
        map['vipConfig'],
        BareMetalAdminVipConfigResponse.fromMap,
      ),
    );
  }
}
