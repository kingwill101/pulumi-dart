// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_pool.dart';
import 'application_security_group.dart';
import 'backend_address_pool.dart';
import 'inbound_nat_rule.dart';
import 'public_ipaddress.dart';
import 'sub_resource.dart';
import 'subnet.dart';
import 'virtual_network_tap.dart';

/// IPConfiguration in a network interface.
class const NetworkInterfaceIPConfiguration({
  /// The reference to ApplicationGatewayBackendAddressPool resource.
  final pulumi.Input<List<ApplicationGatewayBackendAddressPool>?>?
  applicationGatewayBackendAddressPools,

  /// Application security groups in which the IP configuration is included.
  final pulumi.Input<List<ApplicationSecurityGroup>?>?
  applicationSecurityGroups,

  /// The reference to gateway load balancer frontend IP.
  final pulumi.Input<SubResource?>? gatewayLoadBalancer,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The reference to LoadBalancerBackendAddressPool resource.
  final pulumi.Input<List<BackendAddressPool>?>?
  loadBalancerBackendAddressPools,

  /// A list of references of LoadBalancerInboundNatRules.
  final pulumi.Input<List<InboundNatRule>?>? loadBalancerInboundNatRules,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Whether this is a primary customer address on the network interface.
  final pulumi.Input<bool?>? primary,

  /// Private IP address of the IP configuration. It can be a single IP address or a CIDR block in the format &lt;address&gt;/&lt;prefix-length&gt;.
  final pulumi.Input<String?>? privateIPAddress,

  /// The private IP address prefix length. If specified and the allocation method is dynamic, the service will allocate a CIDR block instead of a single IP address.
  final pulumi.Input<int?>? privateIPAddressPrefixLength,

  /// Whether the specific IP configuration is IPv4 or IPv6. Default is IPv4.
  final pulumi.Input<dynamic>? privateIPAddressVersion,

  /// The private IP address allocation method.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// Public IP address bound to the IP configuration.
  final pulumi.Input<PublicIPAddress?>? publicIPAddress,

  /// Subnet bound to the IP configuration.
  final pulumi.Input<Subnet?>? subnet,

  /// Resource type.
  final pulumi.Input<String?>? type,

  /// The reference to Virtual Network Taps.
  final pulumi.Input<List<VirtualNetworkTap>?>? virtualNetworkTaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            applicationGatewayBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationSecurityGroup>,
            List<Map<String, dynamic>>
          >(
            applicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationSecurityGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayLoadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(gatewayLoadBalancer, (value) => value.toMap()),
      'id': ?id,
      'loadBalancerBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerInboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatRule>,
            List<Map<String, dynamic>>
          >(
            loadBalancerInboundNatRules,
            (value) =>
                pulumi.Input.encodeList<InboundNatRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'primary': ?primary,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAddressPrefixLength': ?privateIPAddressPrefixLength,
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddress,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
      'type': ?type,
      'virtualNetworkTaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkTap>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkTaps,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkTap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayBackendAddressPools: pulumi.decodeOptionalInput(
        map['applicationGatewayBackendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddressPool.fromMap,
        ),
      ),
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationSecurityGroup.fromMap),
      ),
      gatewayLoadBalancer: pulumi.decodeOptionalObjectInput(
        map['gatewayLoadBalancer'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancerBackendAddressPools: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPools'],
        (value) => pulumi.decodeObjectList(value, BackendAddressPool.fromMap),
      ),
      loadBalancerInboundNatRules: pulumi.decodeOptionalInput(
        map['loadBalancerInboundNatRules'],
        (value) => pulumi.decodeObjectList(value, InboundNatRule.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAddressPrefixLength: pulumi.decodeOptionalInput(
        map['privateIPAddressPrefixLength'],
        pulumi.decodeInt,
      ),
      privateIPAddressVersion: pulumi.decodeOptionalInput(
        map['privateIPAddressVersion'],
        (value) => value,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddress.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      virtualNetworkTaps: pulumi.decodeOptionalInput(
        map['virtualNetworkTaps'],
        (value) => pulumi.decodeObjectList(value, VirtualNetworkTap.fromMap),
      ),
    );
  }
}
