// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_agents_connector_secrets_args_doc}
/// Arguments for listAgentsConnectorSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_agents_connector_secrets_args_doc}
class const ListAgentsConnectorSecretsArgs({
  /// The name of the Agent
  required final pulumi.Input<String> agentName,

  /// The name of the AgentConnector
  required final pulumi.Input<String> connectorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': agentName,
      'connectorName': connectorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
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
