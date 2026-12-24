// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_address_pool_reference.dart';
import 'load_balancer_nat_rule_reference.dart';
import 'public_ip_reference.dart';
import 'subnet_reference.dart';

/// Defines NIC IP configuration properties.
class const NicIpConfigurationResourceSettings({
  /// Gets or sets the references of the load balancer backend address pools.
  final pulumi.Input<List<LoadBalancerBackendAddressPoolReference>?>?
  loadBalancerBackendAddressPools,

  /// Gets or sets the references of the load balancer NAT rules.
  final pulumi.Input<List<LoadBalancerNatRuleReference>?>? loadBalancerNatRules,

  /// Gets or sets the IP configuration name.
  final pulumi.Input<String?>? name,

  /// Gets or sets a value indicating whether this IP configuration is the primary.
  final pulumi.Input<bool?>? primary,

  /// Gets or sets the private IP address of the network interface IP Configuration.
  final pulumi.Input<String?>? privateIpAddress,

  /// Gets or sets the private IP address allocation method.
  final pulumi.Input<String?>? privateIpAllocationMethod,

  /// Defines reference to a public IP.
  final pulumi.Input<PublicIpReference?>? publicIp,

  /// Defines reference to subnet.
  final pulumi.Input<SubnetReference?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerBackendAddressPoolReference>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendAddressPoolReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerNatRuleReference>,
            List<Map<String, dynamic>>
          >(
            loadBalancerNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerNatRuleReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'primary': ?primary,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAllocationMethod': ?privateIpAllocationMethod,
      'publicIp':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIpReference,
            Map<String, dynamic>
          >(publicIp, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetReference,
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
          LoadBalancerBackendAddressPoolReference.fromMap,
        ),
      ),
      loadBalancerNatRules: pulumi.decodeOptionalInput(
        map['loadBalancerNatRules'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerNatRuleReference.fromMap,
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
        PublicIpReference.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetReference.fromMap,
      ),
    );
  }
}
