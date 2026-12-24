// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_customizable_connector_definition_args_doc}
/// Arguments for getCustomizableConnectorDefinition.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_customizable_connector_definition_args_doc}
class const GetCustomizableConnectorDefinitionArgs({
  /// The data connector definition name.
  required final pulumi.Input<String> dataConnectorDefinitionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorDefinitionName': dataConnectorDefinitionName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorDefinitionName: pulumi.decodeInput(
        map['dataConnectorDefinitionName'],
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
