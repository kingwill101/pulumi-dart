// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_load_balancer_tunnel_interface.dart';
import 'load_balancer_backend_address.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_load_balancer_backend_address_pool_args_doc}
/// The set of arguments for LoadBalancerBackendAddressPool.
/// {@endtemplate}
/// {@macro pulumi_network_load_balancer_backend_address_pool_args_doc}
class const LoadBalancerBackendAddressPoolArgs({
  /// The name of the backend address pool.
  final pulumi.Input<String?>? backendAddressPoolName,

  /// Amount of seconds Load Balancer waits for before sending RESET to client and backend address.
  final pulumi.Input<int?>? drainPeriodInSeconds,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of backend addresses.
  final pulumi.Input<List<LoadBalancerBackendAddress>?>?
  loadBalancerBackendAddresses,

  /// The name of the load balancer.
  required final pulumi.Input<String> loadBalancerName,

  /// The location of the backend address pool.
  final pulumi.Input<String?>? location,

  /// The name of the resource that is unique within the set of backend address pools used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Backend address synchronous mode for the backend pool
  final pulumi.Input<dynamic>? syncMode,

  /// An array of gateway load balancer tunnel interfaces.
  final pulumi.Input<List<GatewayLoadBalancerTunnelInterface>?>?
  tunnelInterfaces,

  /// A reference to a virtual network.
  final pulumi.Input<SubResource?>? virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolName': ?backendAddressPoolName,
      'drainPeriodInSeconds': ?drainPeriodInSeconds,
      'id': ?id,
      'loadBalancerBackendAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerBackendAddress>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerName': loadBalancerName,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'syncMode': ?syncMode,
      'tunnelInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayLoadBalancerTunnelInterface>,
            List<Map<String, dynamic>>
          >(
            tunnelInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayLoadBalancerTunnelInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolName: pulumi.decodeOptionalInput(
        map['backendAddressPoolName'],
        pulumi.decodeString,
      ),
      drainPeriodInSeconds: pulumi.decodeOptionalInput(
        map['drainPeriodInSeconds'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancerBackendAddresses: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddresses'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerBackendAddress.fromMap),
      ),
      loadBalancerName: pulumi.decodeInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      syncMode: pulumi.decodeOptionalInput(map['syncMode'], (value) => value),
      tunnelInterfaces: pulumi.decodeOptionalInput(
        map['tunnelInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayLoadBalancerTunnelInterface.fromMap,
        ),
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
    );
  }
}
