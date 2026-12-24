// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'companion_agent_ces_tool_spec.dart';
import 'companion_agent_skill_config.dart';
import 'companion_agent_toolset_tool.dart';

/// {@template pulumi_diagflow_companion_agent_companion_agent_args_doc}
/// The set of arguments for CompanionAgent.
/// {@endtemplate}
/// {@macro pulumi_diagflow_companion_agent_companion_agent_args_doc}
class const CompanionAgentArgs({
  /// List of CES tool specs that the companion agent can choose from.
  /// Structure is documented below.
  final pulumi.Input<List<CompanionAgentCesToolSpec>?>? cesToolSpecs,

  /// The ID to use for the companion agent, which will become the final component of the companion agent's resource name.
  required final pulumi.Input<String> companionAgentId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description for the companion agent.
  final pulumi.Input<String?>? description,

  /// Display name for the companion agent.
  final pulumi.Input<String?>? displayName,

  /// The location of the companion agent.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// List of skill configs for the companion agent.
  /// At most one skill config of each type (for example, at most one `guidanceSkillConfig`) may be configured.
  /// Structure is documented below.
  final pulumi.Input<List<CompanionAgentSkillConfig>?>? skillConfigs,

  /// List of CES toolset specs that the companion agent can choose from.
  /// Structure is documented below.
  final pulumi.Input<List<CompanionAgentToolsetTool>?>? toolsetTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cesToolSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CompanionAgentCesToolSpec>,
            List<Map<String, dynamic>>
          >(
            cesToolSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  CompanionAgentCesToolSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'companionAgentId': companionAgentId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
      'skillConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CompanionAgentSkillConfig>,
            List<Map<String, dynamic>>
          >(
            skillConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  CompanionAgentSkillConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolsetTools':
          ?pulumi.Input.mapOptionalInputValue<
            List<CompanionAgentToolsetTool>,
            List<Map<String, dynamic>>
          >(
            toolsetTools,
            (value) =>
                pulumi.Input.encodeList<
                  CompanionAgentToolsetTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cesToolSpecs: pulumi.decodeOptionalInput(
        map['cesToolSpecs'],
        (value) =>
            pulumi.decodeObjectList(value, CompanionAgentCesToolSpec.fromMap),
      ),
      companionAgentId: pulumi.decodeInput(
        map['companionAgentId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      skillConfigs: pulumi.decodeOptionalInput(
        map['skillConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, CompanionAgentSkillConfig.fromMap),
      ),
      toolsetTools: pulumi.decodeOptionalInput(
        map['toolsetTools'],
        (value) =>
            pulumi.decodeObjectList(value, CompanionAgentToolsetTool.fromMap),
      ),
    );
  }
}
