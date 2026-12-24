// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_gateway_connection_get_gateway_connection_args_doc}
/// Arguments for getGatewayConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_gateway_connection_get_gateway_connection_args_doc}
class const GetGatewayConnectionArgs({
  /// Specifies the name of the Virtual Network Gateway Connection.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Virtual Network Gateway Connection is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
