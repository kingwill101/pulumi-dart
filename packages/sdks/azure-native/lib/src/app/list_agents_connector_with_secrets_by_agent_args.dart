// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_agents_connector_with_secrets_by_agent_args_doc}
/// Arguments for listAgentsConnectorWithSecretsByAgent.
/// {@endtemplate}
/// {@macro pulumi_app_list_agents_connector_with_secrets_by_agent_args_doc}
class const ListAgentsConnectorWithSecretsByAgentArgs({
  /// The name of the Agent
  required final pulumi.Input<String> agentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': agentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
