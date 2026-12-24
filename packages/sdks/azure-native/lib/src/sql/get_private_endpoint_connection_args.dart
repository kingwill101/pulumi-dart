// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_private_endpoint_connection_args_doc}
/// Arguments for getPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_sql_get_private_endpoint_connection_args_doc}
class const GetPrivateEndpointConnectionArgs({
  /// The name of the private endpoint connection.
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnectionName: pulumi.decodeInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
