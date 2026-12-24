// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool_tunnel_interface.dart';

/// {@template pulumi_lb_backend_address_pool_backend_address_pool_args_doc}
/// The set of arguments for BackendAddressPool.
/// {@endtemplate}
/// {@macro pulumi_lb_backend_address_pool_backend_address_pool_args_doc}
class const BackendAddressPoolArgs({
  /// The ID of the Load Balancer in which to create the Backend Address Pool. Changing this forces a new resource to be created.
  required final pulumi.Input<String> loadbalancerId,

  /// Specifies the name of the Backend Address Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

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
      'loadbalancerId': loadbalancerId,
      'name': ?name,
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
      loadbalancerId: pulumi.decodeInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
