// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_integration_runtime_connection_info_args_doc}
/// Arguments for getIntegrationRuntimeConnectionInfo.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_integration_runtime_connection_info_args_doc}
class const GetIntegrationRuntimeConnectionInfoArgs({
  /// Integration runtime name
  required final pulumi.Input<String> integrationRuntimeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationRuntimeName': integrationRuntimeName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationRuntimeName: pulumi.decodeInput(
        map['integrationRuntimeName'],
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
