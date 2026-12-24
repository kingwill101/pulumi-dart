// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_f5_big_ip_config.dart';
import 'vmware_manual_lb_config.dart';
import 'vmware_metal_lb_config.dart';
import 'vmware_vip_config.dart';

/// Specifies the locad balancer config for the VMware user cluster.
class const VmwareLoadBalancerConfig({
  /// Configuration for F5 Big IP typed load balancers.
  final pulumi.Input<VmwareF5BigIpConfig?>? f5Config,

  /// Manually configured load balancers.
  final pulumi.Input<VmwareManualLbConfig?>? manualLbConfig,

  /// Configuration for MetalLB typed load balancers.
  final pulumi.Input<VmwareMetalLbConfig?>? metalLbConfig,

  /// The VIPs used by the load balancer.
  final pulumi.Input<VmwareVipConfig?>? vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'f5Config':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareF5BigIpConfig,
            Map<String, dynamic>
          >(f5Config, (value) => value.toMap()),
      'manualLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareManualLbConfig,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareMetalLbConfig,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'vipConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareVipConfig,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      f5Config: pulumi.decodeOptionalObjectInput(
        map['f5Config'],
        VmwareF5BigIpConfig.fromMap,
      ),
      manualLbConfig: pulumi.decodeOptionalObjectInput(
        map['manualLbConfig'],
        VmwareManualLbConfig.fromMap,
      ),
      metalLbConfig: pulumi.decodeOptionalObjectInput(
        map['metalLbConfig'],
        VmwareMetalLbConfig.fromMap,
      ),
      vipConfig: pulumi.decodeOptionalObjectInput(
        map['vipConfig'],
        VmwareVipConfig.fromMap,
      ),
    );
  }
}
