// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcareapis_get_workspace_private_endpoint_connection_args_doc}
/// Arguments for getWorkspacePrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_get_workspace_private_endpoint_connection_args_doc}
class const GetWorkspacePrivateEndpointConnectionArgs({
  /// The name of the private endpoint connection associated with the Azure resource
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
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
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
