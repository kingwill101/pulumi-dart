// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool.dart';
import 'frontend_ipconfiguration.dart';
import 'load_balancer_rule.dart';
import 'probe.dart';

/// Load Balancer resource properties
class const LoadBalancerProperties({
  /// backendAddressPools for the loadbalancer
  final pulumi.Input<List<BackendAddressPool>?>? backendAddressPools,

  /// Frontend IPs for the loadbalancer.
  required final pulumi.Input<List<FrontendIPConfiguration>>
  frontendIPConfigurations,

  /// load balancer rules
  final pulumi.Input<List<LoadBalancerRule>?>? loadBalancingRules,

  /// load balancer health probes
  final pulumi.Input<List<Probe>?>? probes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendIPConfigurations':
          pulumi.Input.mapInputValue<
            List<FrontendIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FrontendIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerRule>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<LoadBalancerRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Probe>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) => pulumi.Input.encodeList<Probe, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(value, BackendAddressPool.fromMap),
      ),
      frontendIPConfigurations: pulumi.decodeInput(
        map['frontendIPConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, FrontendIPConfiguration.fromMap),
      ),
      loadBalancingRules: pulumi.decodeOptionalInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, LoadBalancerRule.fromMap),
      ),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, Probe.fromMap),
      ),
    );
  }
}
