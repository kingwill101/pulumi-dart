// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool_response.dart';
import 'frontend_ipconfiguration_response.dart';
import 'load_balancer_rule_response.dart';
import 'load_balancer_status_response.dart';
import 'probe_response.dart';

/// Load Balancer resource properties
class const LoadBalancerPropertiesResponse({
  /// backendAddressPools for the loadbalancer
  final pulumi.Input<List<BackendAddressPoolResponse>?>? backendAddressPools,

  /// Frontend IPs for the loadbalancer.
  required final pulumi.Input<List<FrontendIPConfigurationResponse>>
  frontendIPConfigurations,

  /// load balancer rules
  final pulumi.Input<List<LoadBalancerRuleResponse>?>? loadBalancingRules,

  /// load balancer health probes
  final pulumi.Input<List<ProbeResponse>?>? probes,

  /// Provisioning state of the Load Balancer
  required final pulumi.Input<String> provisioningState,

  /// observed state of the load balancer
  required final pulumi.Input<LoadBalancerStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendIPConfigurations':
          pulumi.Input.mapInputValue<
            List<FrontendIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FrontendIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerRuleResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProbeResponse>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) =>
                pulumi.Input.encodeList<ProbeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'provisioningState': provisioningState,
      'status':
          pulumi.Input.mapInputValue<
            LoadBalancerStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) =>
            pulumi.decodeObjectList(value, BackendAddressPoolResponse.fromMap),
      ),
      frontendIPConfigurations: pulumi.decodeInput(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontendIPConfigurationResponse.fromMap,
        ),
      ),
      loadBalancingRules: pulumi.decodeOptionalInput(
        map['loadBalancingRules'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerRuleResponse.fromMap),
      ),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, ProbeResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        LoadBalancerStatusResponse.fromMap,
      ),
    );
  }
}
