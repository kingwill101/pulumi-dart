// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_load_balancer_tunnel_interface_response.dart';
import 'load_balancer_backend_address_response.dart';
import 'network_interface_ipconfiguration_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getLoadBalancerBackendAddressPool.
class const GetLoadBalancerBackendAddressPoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// An array of references to IP addresses defined in network interfaces.
  final List<NetworkInterfaceIPConfigurationResponse>? backendIPConfigurations,

  /// Amount of seconds Load Balancer waits for before sending RESET to client and backend address.
  final int? drainPeriodInSeconds,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// An array of references to inbound NAT rules that use this backend address pool.
  final List<SubResourceResponse>? inboundNatRules,

  /// An array of backend addresses.
  final List<LoadBalancerBackendAddressResponse>? loadBalancerBackendAddresses,

  /// An array of references to load balancing rules that use this backend address pool.
  final List<SubResourceResponse>? loadBalancingRules,

  /// The location of the backend address pool.
  final String? location,

  /// The name of the resource that is unique within the set of backend address pools used by the load balancer. This name can be used to access the resource.
  final String? name,

  /// A reference to an outbound rule that uses this backend address pool.
  final SubResourceResponse? outboundRule,

  /// An array of references to outbound rules that use this backend address pool.
  final List<SubResourceResponse>? outboundRules,

  /// The provisioning state of the backend address pool resource.
  final String? provisioningState,

  /// Backend address synchronous mode for the backend pool
  final String? syncMode,

  /// An array of gateway load balancer tunnel interfaces.
  final List<GatewayLoadBalancerTunnelInterfaceResponse>? tunnelInterfaces,

  /// Type of the resource.
  final String? type,

  /// A reference to a virtual network.
  final SubResourceResponse? virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backendIPConfigurations': ?switch (backendIPConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'drainPeriodInSeconds': ?drainPeriodInSeconds,
      'etag': ?etag,
      'id': ?id,
      'inboundNatRules': ?switch (inboundNatRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'loadBalancerBackendAddresses': ?switch (loadBalancerBackendAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LoadBalancerBackendAddressResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'loadBalancingRules': ?switch (loadBalancingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'outboundRule': ?outboundRule?.toMap(),
      'outboundRules': ?switch (outboundRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'syncMode': ?syncMode,
      'tunnelInterfaces': ?switch (tunnelInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GatewayLoadBalancerTunnelInterfaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'virtualNetwork': ?virtualNetwork?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backendIPConfigurations: pulumi.decodeOptional(
        map['backendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationResponse.fromMap,
        ),
      ),
      drainPeriodInSeconds: pulumi.decodeOptional(
        map['drainPeriodInSeconds'],
        pulumi.decodeInt,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundNatRules: pulumi.decodeOptional(
        map['inboundNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      loadBalancerBackendAddresses: pulumi.decodeOptional(
        map['loadBalancerBackendAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerBackendAddressResponse.fromMap,
        ),
      ),
      loadBalancingRules: pulumi.decodeOptional(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundRule: pulumi.decodeNullableObject(
        map['outboundRule'],
        SubResourceResponse.fromMap,
      ),
      outboundRules: pulumi.decodeOptional(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      syncMode: pulumi.decodeOptional(map['syncMode'], pulumi.decodeString),
      tunnelInterfaces: pulumi.decodeOptional(
        map['tunnelInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayLoadBalancerTunnelInterfaceResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetwork: pulumi.decodeNullableObject(
        map['virtualNetwork'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
