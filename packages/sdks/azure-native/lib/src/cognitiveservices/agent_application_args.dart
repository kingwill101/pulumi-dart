// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentic_application_properties.dart';

/// {@template pulumi_cognitiveservices_agent_application_args_doc}
/// The set of arguments for AgentApplication.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_agent_application_args_doc}
class const AgentApplicationArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Name for the Agent Application.
  final pulumi.Input<String?>? name,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<AgenticApplicationProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': ?name,
      'projectName': projectName,
      'properties':
          pulumi.Input.mapInputValue<
            AgenticApplicationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        AgenticApplicationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
