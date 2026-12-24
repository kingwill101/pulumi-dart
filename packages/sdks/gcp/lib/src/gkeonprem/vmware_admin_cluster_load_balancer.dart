// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_load_balancer_f5_config.dart';
import 'vmware_admin_cluster_load_balancer_manual_lb_config.dart';
import 'vmware_admin_cluster_load_balancer_metal_lb_config.dart';
import 'vmware_admin_cluster_load_balancer_vip_config.dart';

class const VmwareAdminClusterLoadBalancer({
  /// Configuration for F5 Big IP typed load balancers.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterLoadBalancerF5Config?>? f5Config,

  /// Manually configured load balancers.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterLoadBalancerManualLbConfig?>?
  manualLbConfig,

  /// Metal LB load balancers.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterLoadBalancerMetalLbConfig?>?
  metalLbConfig,

  /// Specified the VMware Load Balancer Config
  /// Structure is documented below.
  required final pulumi.Input<VmwareAdminClusterLoadBalancerVipConfig>
  vipConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'f5Config':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterLoadBalancerF5Config,
            Map<String, dynamic>
          >(f5Config, (value) => value.toMap()),
      'manualLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterLoadBalancerManualLbConfig,
            Map<String, dynamic>
          >(manualLbConfig, (value) => value.toMap()),
      'metalLbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterLoadBalancerMetalLbConfig,
            Map<String, dynamic>
          >(metalLbConfig, (value) => value.toMap()),
      'vipConfig':
          pulumi.Input.mapInputValue<
            VmwareAdminClusterLoadBalancerVipConfig,
            Map<String, dynamic>
          >(vipConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      f5Config: pulumi.decodeOptionalObjectInput(
        map['f5Config'],
        VmwareAdminClusterLoadBalancerF5Config.fromMap,
      ),
      manualLbConfig: pulumi.decodeOptionalObjectInput(
        map['manualLbConfig'],
        VmwareAdminClusterLoadBalancerManualLbConfig.fromMap,
      ),
      metalLbConfig: pulumi.decodeOptionalObjectInput(
        map['metalLbConfig'],
        VmwareAdminClusterLoadBalancerMetalLbConfig.fromMap,
      ),
      vipConfig: pulumi.decodeObjectInput(
        map['vipConfig'],
        VmwareAdminClusterLoadBalancerVipConfig.fromMap,
      ),
    );
  }
}
