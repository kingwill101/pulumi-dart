// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databricks_get_workspace_private_endpoint_connection_get_workspace_private_endpoint_connection_args_doc}
/// Arguments for getWorkspacePrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_databricks_get_workspace_private_endpoint_connection_get_workspace_private_endpoint_connection_args_doc}
class const GetWorkspacePrivateEndpointConnectionArgs({
  /// The resource ID of the Private Endpoint.
  required final pulumi.Input<String> privateEndpointId,

  /// The resource ID of the Databricks Workspace.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointId': privateEndpointId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointId: pulumi.decodeInput(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
