// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_agent_spaces_connector_secrets_args_doc}
/// Arguments for listAgentSpacesConnectorSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_agent_spaces_connector_secrets_args_doc}
class const ListAgentSpacesConnectorSecretsArgs({
  /// The name of the AgentSpace
  required final pulumi.Input<String> agentSpaceName,

  /// The name of the AgentSpaceConnector
  required final pulumi.Input<String> connectorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceName': agentSpaceName,
      'connectorName': connectorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpaceName: pulumi.decodeInput(
        map['agentSpaceName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
