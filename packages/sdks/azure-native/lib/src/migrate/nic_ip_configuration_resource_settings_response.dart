// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_address_pool_reference_response.dart';
import 'load_balancer_nat_rule_reference_response.dart';
import 'public_ip_reference_response.dart';
import 'subnet_reference_response.dart';

/// Defines NIC IP configuration properties.
class const NicIpConfigurationResourceSettingsResponse({
  /// Gets or sets the references of the load balancer backend address pools.
  final pulumi.Input<List<LoadBalancerBackendAddressPoolReferenceResponse>?>?
  loadBalancerBackendAddressPools,

  /// Gets or sets the references of the load balancer NAT rules.
  final pulumi.Input<List<LoadBalancerNatRuleReferenceResponse>?>?
  loadBalancerNatRules,

  /// Gets or sets the IP configuration name.
  final pulumi.Input<String?>? name,

  /// Gets or sets a value indicating whether this IP configuration is the primary.
  final pulumi.Input<bool?>? primary,

  /// Gets or sets the private IP address of the network interface IP Configuration.
  final pulumi.Input<String?>? privateIpAddress,

  /// Gets or sets the private IP address allocation method.
  final pulumi.Input<String?>? privateIpAllocationMethod,

  /// Defines reference to a public IP.
  final pulumi.Input<PublicIpReferenceResponse?>? publicIp,

  /// Defines reference to subnet.
  final pulumi.Input<SubnetReferenceResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerBackendAddressPoolReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendAddressPoolReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerNatRuleReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerNatRuleReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'primary': ?primary,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAllocationMethod': ?privateIpAllocationMethod,
      'publicIp':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIpReferenceResponse,
            Map<String, dynamic>
          >(publicIp, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetReferenceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerBackendAddressPools: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerBackendAddressPoolReferenceResponse.fromMap,
        ),
      ),
      loadBalancerNatRules: pulumi.decodeOptionalInput(
        map['loadBalancerNatRules'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerNatRuleReferenceResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIpAllocationMethod'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalObjectInput(
        map['publicIp'],
        PublicIpReferenceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetReferenceResponse.fromMap,
      ),
    );
  }
}
