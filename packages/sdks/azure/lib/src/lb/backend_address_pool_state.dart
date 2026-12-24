// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool_tunnel_interface.dart';

/// Input properties used for looking up and filtering BackendAddressPool resources.
class const BackendAddressPoolState({
  /// The Backend IP Configurations associated with this Backend Address Pool.
  final pulumi.Input<List<String>?>? backendIpConfigurations,

  /// An array of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool.
  final pulumi.Input<List<String>?>? inboundNatRules,

  /// The Load Balancing Rules associated with this Backend Address Pool.
  final pulumi.Input<List<String>?>? loadBalancingRules,

  /// The ID of the Load Balancer in which to create the Backend Address Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? loadbalancerId,

  /// Specifies the name of the Backend Address Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An array of the Load Balancing Outbound Rules associated with this Backend Address Pool.
  final pulumi.Input<List<String>?>? outboundRules,

  /// The backend address synchronous mode for the Backend Address Pool. Possible values are `Automatic` and `Manual`. This is required with `virtualNetworkId`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `synchronousMode` can set only for Load Balancer with `Standard` SKU.
  final pulumi.Input<String?>? synchronousMode,

  /// One or more `tunnelInterface` blocks as defined below.
  final pulumi.Input<List<BackendAddressPoolTunnelInterface>?>?
  tunnelInterfaces,

  /// The ID of the Virtual Network within which the Backend Address Pool should exist.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendIpConfigurations': ?backendIpConfigurations,
      'inboundNatRules': ?inboundNatRules,
      'loadBalancingRules': ?loadBalancingRules,
      'loadbalancerId': ?loadbalancerId,
      'name': ?name,
      'outboundRules': ?outboundRules,
      'synchronousMode': ?synchronousMode,
      'tunnelInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPoolTunnelInterface>,
            List<Map<String, dynamic>>
          >(
            tunnelInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPoolTunnelInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendIpConfigurations: pulumi.decodeOptionalInput(
        map['backendIpConfigurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inboundNatRules: pulumi.decodeOptionalInput(
        map['inboundNatRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancingRules: pulumi.decodeOptionalInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadbalancerId: pulumi.decodeOptionalInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundRules: pulumi.decodeOptionalInput(
        map['outboundRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      synchronousMode: pulumi.decodeOptionalInput(
        map['synchronousMode'],
        pulumi.decodeString,
      ),
      tunnelInterfaces: pulumi.decodeOptionalInput(
        map['tunnelInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendAddressPoolTunnelInterface.fromMap,
        ),
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
