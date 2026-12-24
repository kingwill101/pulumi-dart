// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_load_balancer_tunnel_interface.dart';
import 'load_balancer_backend_address.dart';
import 'sub_resource.dart';

/// Pool of backend IP addresses.
class const BackendAddressPool({
  /// Amount of seconds Load Balancer waits for before sending RESET to client and backend address.
  final pulumi.Input<int?>? drainPeriodInSeconds,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of backend addresses.
  final pulumi.Input<List<LoadBalancerBackendAddress>?>?
  loadBalancerBackendAddresses,

  /// The location of the backend address pool.
  final pulumi.Input<String?>? location,

  /// The name of the resource that is unique within the set of backend address pools used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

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
      'location': ?location,
      'name': ?name,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
