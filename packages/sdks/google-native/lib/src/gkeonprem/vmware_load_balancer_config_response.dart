// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_f5_big_ip_config_response.dart';
import 'vmware_manual_lb_config_response.dart';
import 'vmware_metal_lb_config_response.dart';
import 'vmware_seesaw_config_response.dart';
import 'vmware_vip_config_response.dart';

/// Specifies the locad balancer config for the VMware user cluster.
class const VmwareLoadBalancerConfigResponse({
  /// Configuration for F5 Big IP typed load balancers.
  required final pulumi.Input<VmwareF5BigIpConfigResponse> f5Config,

  /// Manually configured load balancers.
  required final pulumi.Input<VmwareManualLbConfigResponse> manualLbConfig,

  /// Configuration for MetalLB typed load balancers.
  required final pulumi.Input<VmwareMetalLbConfigResponse> metalLbConfig,

  /// Configuration for Seesaw typed load balancers.
  required final pulumi.Input<VmwareSeesawConfigResponse> seesawConfig,

  /// The VIPs used by the load balancer.
  required final pulumi.Input<VmwareVipConfigResponse> vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'f5Config':
          pulumi.Input.mapInputValue<
            VmwareF5BigIpConfigResponse,
            Map<String, dynamic>
          >(f5Config, (value) => value.toMap()),
      'manualLbConfig':
          pulumi.Input.mapInputValue<
            VmwareManualLbConfigResponse,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          pulumi.Input.mapInputValue<
            VmwareMetalLbConfigResponse,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'seesawConfig':
          pulumi.Input.mapInputValue<
            VmwareSeesawConfigResponse,
            Map<String, dynamic>
          >(seesawConfig, (value) => value.toMap()),
      'vipConfig':
          pulumi.Input.mapInputValue<
            VmwareVipConfigResponse,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      f5Config: pulumi.decodeObjectInput(
        map['f5Config'],
        VmwareF5BigIpConfigResponse.fromMap,
      ),
      manualLbConfig: pulumi.decodeObjectInput(
        map['manualLbConfig'],
        VmwareManualLbConfigResponse.fromMap,
      ),
      metalLbConfig: pulumi.decodeObjectInput(
        map['metalLbConfig'],
        VmwareMetalLbConfigResponse.fromMap,
      ),
      seesawConfig: pulumi.decodeObjectInput(
        map['seesawConfig'],
        VmwareSeesawConfigResponse.fromMap,
      ),
      vipConfig: pulumi.decodeObjectInput(
        map['vipConfig'],
        VmwareVipConfigResponse.fromMap,
      ),
    );
  }
}
