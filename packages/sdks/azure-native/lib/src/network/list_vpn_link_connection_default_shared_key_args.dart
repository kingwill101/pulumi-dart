// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_vpn_link_connection_default_shared_key_args_doc}
/// Arguments for listVpnLinkConnectionDefaultSharedKey.
/// {@endtemplate}
/// {@macro pulumi_network_list_vpn_link_connection_default_shared_key_args_doc}
class const ListVpnLinkConnectionDefaultSharedKeyArgs({
  /// The name of the vpn connection.
  required final pulumi.Input<String> connectionName,

  /// The name of the gateway.
  required final pulumi.Input<String> gatewayName,

  /// The name of the vpn link connection.
  required final pulumi.Input<String> linkConnectionName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'gatewayName': gatewayName,
      'linkConnectionName': linkConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      linkConnectionName: pulumi.decodeInput(
        map['linkConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
