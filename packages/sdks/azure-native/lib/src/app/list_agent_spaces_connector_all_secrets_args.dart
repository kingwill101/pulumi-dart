// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_agent_spaces_connector_all_secrets_args_doc}
/// Arguments for listAgentSpacesConnectorAllSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_agent_spaces_connector_all_secrets_args_doc}
class const ListAgentSpacesConnectorAllSecretsArgs({
  /// The name of the AgentSpace
  required final pulumi.Input<String> agentSpaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceName': agentSpaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpaceName: pulumi.decodeInput(
        map['agentSpaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
