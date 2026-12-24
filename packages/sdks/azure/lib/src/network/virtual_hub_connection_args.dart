// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_connection_routing.dart';

/// {@template pulumi_network_virtual_hub_connection_virtual_hub_connection_args_doc}
/// The set of arguments for VirtualHubConnection.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_hub_connection_virtual_hub_connection_args_doc}
class const VirtualHubConnectionArgs({
  /// Should Internet Security be enabled to secure internet traffic? Defaults to `false`.
  final pulumi.Input<bool?>? internetSecurityEnabled,

  /// The Name which should be used for this Connection, which must be unique within the Virtual Hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Virtual Network which the Virtual Hub should be connected to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> remoteVirtualNetworkId,

  /// A `routing` block as defined below.
  final pulumi.Input<VirtualHubConnectionRouting?>? routing,

  /// The ID of the Virtual Hub within which this connection should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetSecurityEnabled': ?internetSecurityEnabled,
      'name': ?name,
      'remoteVirtualNetworkId': remoteVirtualNetworkId,
      'routing':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHubConnectionRouting,
            Map<String, dynamic>
          >(routing, (value) => value.toMap()),
      'virtualHubId': virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetSecurityEnabled: pulumi.decodeOptionalInput(
        map['internetSecurityEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      remoteVirtualNetworkId: pulumi.decodeInput(
        map['remoteVirtualNetworkId'],
        pulumi.decodeString,
      ),
      routing: pulumi.decodeOptionalObjectInput(
        map['routing'],
        VirtualHubConnectionRouting.fromMap,
      ),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
