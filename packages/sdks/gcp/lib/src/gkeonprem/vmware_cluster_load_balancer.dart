// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_load_balancer_f5_config.dart';
import 'vmware_cluster_load_balancer_manual_lb_config.dart';
import 'vmware_cluster_load_balancer_metal_lb_config.dart';
import 'vmware_cluster_load_balancer_vip_config.dart';

class const VMwareClusterLoadBalancer({
  /// Configuration for F5 Big IP typed load balancers.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterLoadBalancerF5Config?>? f5Config,

  /// Manually configured load balancers.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterLoadBalancerManualLbConfig?>? manualLbConfig,

  /// Configuration for MetalLB typed load balancers.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterLoadBalancerMetalLbConfig?>? metalLbConfig,

  /// The VIPs used by the load balancer.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterLoadBalancerVipConfig?>? vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'f5Config':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterLoadBalancerF5Config,
            Map<String, dynamic>
          >(f5Config, (value) => value.toMap()),
      'manualLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterLoadBalancerManualLbConfig,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterLoadBalancerMetalLbConfig,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'vipConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterLoadBalancerVipConfig,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      f5Config: pulumi.decodeOptionalObjectInput(
        map['f5Config'],
        VMwareClusterLoadBalancerF5Config.fromMap,
      ),
      manualLbConfig: pulumi.decodeOptionalObjectInput(
        map['manualLbConfig'],
        VMwareClusterLoadBalancerManualLbConfig.fromMap,
      ),
      metalLbConfig: pulumi.decodeOptionalObjectInput(
        map['metalLbConfig'],
        VMwareClusterLoadBalancerMetalLbConfig.fromMap,
      ),
      vipConfig: pulumi.decodeOptionalObjectInput(
        map['vipConfig'],
        VMwareClusterLoadBalancerVipConfig.fromMap,
      ),
    );
  }
}
