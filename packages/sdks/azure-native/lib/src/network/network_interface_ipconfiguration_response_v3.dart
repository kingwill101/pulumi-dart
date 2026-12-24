// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_pool_virtual_network_appliance_response.dart';
import 'application_security_group_response.dart';
import 'backend_address_pool_response.dart';
import 'inbound_nat_rule_response.dart';
import 'network_interface_ipconfiguration_private_link_connection_properties_response.dart';
import 'public_ipaddress_virtual_network_appliance_response.dart';
import 'sub_resource_response.dart';
import 'subnet_response.dart';
import 'virtual_network_tap_virtual_network_appliance_response.dart';

/// IPConfiguration in a network interface.
class const NetworkInterfaceIPConfigurationResponseV3({
  /// The reference to ApplicationGatewayBackendAddressPool resource.
  final pulumi.Input<
    List<ApplicationGatewayBackendAddressPoolVirtualNetworkApplianceResponse>?
  >?
  applicationGatewayBackendAddressPools,

  /// Application security groups in which the IP configuration is included.
  final pulumi.Input<List<ApplicationSecurityGroupResponse>?>?
  applicationSecurityGroups,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The reference to gateway load balancer frontend IP.
  final pulumi.Input<SubResourceResponse?>? gatewayLoadBalancer,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The reference to LoadBalancerBackendAddressPool resource.
  final pulumi.Input<List<BackendAddressPoolResponse>?>?
  loadBalancerBackendAddressPools,

  /// A list of references of LoadBalancerInboundNatRules.
  final pulumi.Input<List<InboundNatRuleResponse>?>?
  loadBalancerInboundNatRules,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// Whether this is a primary customer address on the network interface.
  final pulumi.Input<bool?>? primary,

  /// Private IP address of the IP configuration. It can be a single IP address or a CIDR block in the format &lt;address&gt;/&lt;prefix-length&gt;.
  final pulumi.Input<String?>? privateIPAddress,

  /// The private IP address prefix length. If specified and the allocation method is dynamic, the service will allocate a CIDR block instead of a single IP address.
  final pulumi.Input<int?>? privateIPAddressPrefixLength,

  /// Whether the specific IP configuration is IPv4 or IPv6. Default is IPv4.
  final pulumi.Input<String?>? privateIPAddressVersion,

  /// The private IP address allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// PrivateLinkConnection properties for the network interface.
  required final pulumi.Input<
    NetworkInterfaceIPConfigurationPrivateLinkConnectionPropertiesResponse
  >
  privateLinkConnectionProperties,

  /// The provisioning state of the network interface IP configuration.
  required final pulumi.Input<String> provisioningState,

  /// Public IP address bound to the IP configuration.
  final pulumi.Input<PublicIPAddressVirtualNetworkApplianceResponse?>?
  publicIPAddress,

  /// Subnet bound to the IP configuration.
  final pulumi.Input<SubnetResponse?>? subnet,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The reference to Virtual Network Taps.
  final pulumi.Input<List<VirtualNetworkTapVirtualNetworkApplianceResponse>?>?
  virtualNetworkTaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationGatewayBackendAddressPoolVirtualNetworkApplianceResponse
            >,
            List<Map<String, dynamic>>
          >(
            applicationGatewayBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressPoolVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationSecurityGroupResponse>,
            List<Map<String, dynamic>>
          >(
            applicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationSecurityGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'gatewayLoadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(gatewayLoadBalancer, (value) => value.toMap()),
      'id': ?id,
      'loadBalancerBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerInboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatRuleResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerInboundNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  InboundNatRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'primary': ?primary,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAddressPrefixLength': ?privateIPAddressPrefixLength,
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'privateLinkConnectionProperties':
          pulumi.Input.mapInputValue<
            NetworkInterfaceIPConfigurationPrivateLinkConnectionPropertiesResponse,
            Map<String, dynamic>
          >(privateLinkConnectionProperties, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'type': type,
      'virtualNetworkTaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkTapVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkTaps,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkTapVirtualNetworkApplianceResponse,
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
          ApplicationGatewayBackendAddressPoolVirtualNetworkApplianceResponse
              .fromMap,
        ),
      ),
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      gatewayLoadBalancer: pulumi.decodeOptionalObjectInput(
        map['gatewayLoadBalancer'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancerBackendAddressPools: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPools'],
        (value) =>
            pulumi.decodeObjectList(value, BackendAddressPoolResponse.fromMap),
      ),
      loadBalancerInboundNatRules: pulumi.decodeOptionalInput(
        map['loadBalancerInboundNatRules'],
        (value) =>
            pulumi.decodeObjectList(value, InboundNatRuleResponse.fromMap),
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
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      privateLinkConnectionProperties: pulumi.decodeObjectInput(
        map['privateLinkConnectionProperties'],
        NetworkInterfaceIPConfigurationPrivateLinkConnectionPropertiesResponse
            .fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddressVirtualNetworkApplianceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualNetworkTaps: pulumi.decodeOptionalInput(
        map['virtualNetworkTaps'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkTapVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
    );
  }
}
