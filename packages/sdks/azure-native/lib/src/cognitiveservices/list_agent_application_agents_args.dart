// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_list_agent_application_agents_args_doc}
/// Arguments for listAgentApplicationAgents.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_list_agent_application_agents_args_doc}
class const ListAgentApplicationAgentsArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Name for the Agent Application.
  required final pulumi.Input<String> name,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
