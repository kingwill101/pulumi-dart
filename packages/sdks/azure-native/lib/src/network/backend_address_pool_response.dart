// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_load_balancer_tunnel_interface_response.dart';
import 'load_balancer_backend_address_response.dart';
import 'network_interface_ipconfiguration_response.dart';
import 'sub_resource_response.dart';

/// Pool of backend IP addresses.
class const BackendAddressPoolResponse({
  /// An array of references to IP addresses defined in network interfaces.
  required final pulumi.Input<List<NetworkInterfaceIPConfigurationResponse>>
  backendIPConfigurations,

  /// Amount of seconds Load Balancer waits for before sending RESET to client and backend address.
  final pulumi.Input<int?>? drainPeriodInSeconds,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of references to inbound NAT rules that use this backend address pool.
  required final pulumi.Input<List<SubResourceResponse>> inboundNatRules,

  /// An array of backend addresses.
  final pulumi.Input<List<LoadBalancerBackendAddressResponse>?>?
  loadBalancerBackendAddresses,

  /// An array of references to load balancing rules that use this backend address pool.
  required final pulumi.Input<List<SubResourceResponse>> loadBalancingRules,

  /// The location of the backend address pool.
  final pulumi.Input<String?>? location,

  /// The name of the resource that is unique within the set of backend address pools used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// A reference to an outbound rule that uses this backend address pool.
  required final pulumi.Input<SubResourceResponse> outboundRule,

  /// An array of references to outbound rules that use this backend address pool.
  required final pulumi.Input<List<SubResourceResponse>> outboundRules,

  /// The provisioning state of the backend address pool resource.
  required final pulumi.Input<String> provisioningState,

  /// Backend address synchronous mode for the backend pool
  final pulumi.Input<String?>? syncMode,

  /// An array of gateway load balancer tunnel interfaces.
  final pulumi.Input<List<GatewayLoadBalancerTunnelInterfaceResponse>?>?
  tunnelInterfaces,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// A reference to a virtual network.
  final pulumi.Input<SubResourceResponse?>? virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendIPConfigurations':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            backendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'drainPeriodInSeconds': ?drainPeriodInSeconds,
      'etag': etag,
      'id': ?id,
      'inboundNatRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            inboundNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerBackendAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerBackendAddressResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'outboundRule':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            outboundRule,
            (value) => value.toMap(),
          ),
      'outboundRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            outboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'syncMode': ?syncMode,
      'tunnelInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayLoadBalancerTunnelInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            tunnelInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayLoadBalancerTunnelInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendIPConfigurations: pulumi.decodeInput(
        map['backendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationResponse.fromMap,
        ),
      ),
      drainPeriodInSeconds: pulumi.decodeOptionalInput(
        map['drainPeriodInSeconds'],
        pulumi.decodeInt,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      inboundNatRules: pulumi.decodeInput(
        map['inboundNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      loadBalancerBackendAddresses: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerBackendAddressResponse.fromMap,
        ),
      ),
      loadBalancingRules: pulumi.decodeInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundRule: pulumi.decodeObjectInput(
        map['outboundRule'],
        SubResourceResponse.fromMap,
      ),
      outboundRules: pulumi.decodeInput(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      syncMode: pulumi.decodeOptionalInput(
        map['syncMode'],
        pulumi.decodeString,
      ),
      tunnelInterfaces: pulumi.decodeOptionalInput(
        map['tunnelInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayLoadBalancerTunnelInterfaceResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
