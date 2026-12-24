// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_pool_interface_endpoint_response.dart';
import 'application_security_group_response.dart';
import 'backend_address_pool_interface_endpoint_response.dart';
import 'inbound_nat_rule_interface_endpoint_response.dart';
import 'public_ipaddress_interface_endpoint_response.dart';
import 'subnet_interface_endpoint_response.dart';
import 'virtual_network_tap_interface_endpoint_response.dart';

/// IPConfiguration in a network interface.
class const NetworkInterfaceIPConfigurationResponseV1({
  /// The reference of ApplicationGatewayBackendAddressPool resource.
  final pulumi.Input<
    List<ApplicationGatewayBackendAddressPoolInterfaceEndpointResponse>?
  >?
  applicationGatewayBackendAddressPools,

  /// Application security groups in which the IP configuration is included.
  final pulumi.Input<List<ApplicationSecurityGroupResponse>?>?
  applicationSecurityGroups,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The reference of LoadBalancerBackendAddressPool resource.
  final pulumi.Input<List<BackendAddressPoolInterfaceEndpointResponse>?>?
  loadBalancerBackendAddressPools,

  /// A list of references of LoadBalancerInboundNatRules.
  final pulumi.Input<List<InboundNatRuleInterfaceEndpointResponse>?>?
  loadBalancerInboundNatRules,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Gets whether this is a primary customer address on the network interface.
  final pulumi.Input<bool?>? primary,

  /// Private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// Available from Api-Version 2016-03-30 onwards, it represents whether the specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4.
  final pulumi.Input<String?>? privateIPAddressVersion,

  /// The private IP address allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// The provisioning state of the network interface IP configuration. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// Public IP address bound to the IP configuration.
  final pulumi.Input<PublicIPAddressInterfaceEndpointResponse?>?
  publicIPAddress,

  /// Subnet bound to the IP configuration.
  final pulumi.Input<SubnetInterfaceEndpointResponse?>? subnet,

  /// The reference to Virtual Network Taps.
  final pulumi.Input<List<VirtualNetworkTapInterfaceEndpointResponse>?>?
  virtualNetworkTaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddressPoolInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            applicationGatewayBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressPoolInterfaceEndpointResponse,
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
      'etag': ?etag,
      'id': ?id,
      'loadBalancerBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPoolInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPoolInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerInboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatRuleInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerInboundNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  InboundNatRuleInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'primary': ?primary,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': ?provisioningState,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressInterfaceEndpointResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetInterfaceEndpointResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'virtualNetworkTaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkTapInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkTaps,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkTapInterfaceEndpointResponse,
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
          ApplicationGatewayBackendAddressPoolInterfaceEndpointResponse.fromMap,
        ),
      ),
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancerBackendAddressPools: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendAddressPoolInterfaceEndpointResponse.fromMap,
        ),
      ),
      loadBalancerInboundNatRules: pulumi.decodeOptionalInput(
        map['loadBalancerInboundNatRules'],
        (value) => pulumi.decodeObjectList(
          value,
          InboundNatRuleInterfaceEndpointResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAddressVersion: pulumi.decodeOptionalInput(
        map['privateIPAddressVersion'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddressInterfaceEndpointResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetInterfaceEndpointResponse.fromMap,
      ),
      virtualNetworkTaps: pulumi.decodeOptionalInput(
        map['virtualNetworkTaps'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkTapInterfaceEndpointResponse.fromMap,
        ),
      ),
    );
  }
}
