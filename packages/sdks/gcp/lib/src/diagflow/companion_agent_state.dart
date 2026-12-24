// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'companion_agent_ces_tool_spec.dart';
import 'companion_agent_skill_config.dart';
import 'companion_agent_toolset_tool.dart';

/// Input properties used for looking up and filtering CompanionAgent resources.
class const CompanionAgentState({
  /// List of CES tool specs that the companion agent can choose from.
  /// Structure is documented below.
  final pulumi.Input<List<CompanionAgentCesToolSpec>?>? cesToolSpecs,

  /// The ID to use for the companion agent, which will become the final component of the companion agent's resource name.
  final pulumi.Input<String?>? companionAgentId,

  /// Creation time of this companion agent.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? location,

  /// The unique identifier of the companion agent.
  /// Format: `projects/{project}/locations/{location}/companionAgents/{companion_agent}`.
  final pulumi.Input<String?>? name,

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

  /// Update time of this companion agent.
  final pulumi.Input<String?>? updateTime,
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
      'companionAgentId': ?companionAgentId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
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
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cesToolSpecs: pulumi.decodeOptionalInput(
        map['cesToolSpecs'],
        (value) =>
            pulumi.decodeObjectList(value, CompanionAgentCesToolSpec.fromMap),
      ),
      companionAgentId: pulumi.decodeOptionalInput(
        map['companionAgentId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
