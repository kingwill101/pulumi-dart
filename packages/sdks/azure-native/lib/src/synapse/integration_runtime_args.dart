// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_integration_runtime_args_doc}
/// The set of arguments for IntegrationRuntime.
/// {@endtemplate}
/// {@macro pulumi_synapse_integration_runtime_args_doc}
class const IntegrationRuntimeArgs({
  /// Integration runtime name
  final pulumi.Input<String?>? integrationRuntimeName,

  /// Integration runtime properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationRuntimeName': ?integrationRuntimeName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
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
