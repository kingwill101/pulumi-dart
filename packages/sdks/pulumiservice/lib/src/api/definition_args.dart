// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_agents_definition_args_doc}
/// The set of arguments for Definition.
/// {@endtemplate}
/// {@macro pulumi_api_agents_definition_args_doc}
class const DefinitionArgs({
  /// The approval posture the agent's runs inherit. When omitted, runs are auto-approved, matching scheduled automations. 'manual' makes the agent propose rather than act, and applies to every run of the agent, including scheduled and triggered ones -- such a run stops and waits for a person even though nothing yet notifies them it is waiting, so choose it deliberately for an unattended agent.
  final pulumi.Input<String?>? approvalMode,

  /// A presentation token the console maps to an icon. Not an uploaded asset.
  final pulumi.Input<String?>? avatar,

  /// Instructions that shape how the agent behaves in the team's environment.
  final pulumi.Input<String?>? customInstructions,

  /// The agent definition identifier
  final pulumi.Input<String?>? definitionID,

  /// The human-readable label shown wherever the agent is displayed. Required unless name is supplied, in which case the name is used as the label too.
  final pulumi.Input<String?>? displayName,

  /// The integrations to enable for the agent's tasks, by id. Omitted or null inherits all organization integrations; an empty list enables none.
  final pulumi.Input<List<dynamic>?>? enabledIntegrations,

  /// The model provider the agent's tasks run on: a provider name, or 'pulumi' for Pulumi's built-in models. On creation, omitted, null, or empty uses the organization's default provider; on update, omitted or null keeps the stored provider and empty returns to that default.
  final pulumi.Input<String?>? modelProvider,

  /// The agent's name: lower-case letters, digits and hyphens, at most 64 characters, unique within the organization. Optional -- when omitted it is derived from displayName, so a form that asks for one name still works. A name already taken by another agent is rejected with a 409 rather than silently suffixed. Supplying a different name on an update renames the agent, which is safe because every internal reference is by id.
  final pulumi.Input<String?>? name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// Deprecated. Custom Agent authority is controlled by roleId and this field is ignored.
  final pulumi.Input<String?>? permissionMode,

  /// A one-line description of what this agent is for, shown under its name in the roster.
  final pulumi.Input<String?>? purpose,

  /// Effort the agent's models reason or think at: 'low', 'medium', or 'high', for this agent only. On an 'openai-responses' provider it overrides the provider's reasoning effort; on an 'anthropic-messages' provider it sets the thinking effort of models that support adaptive thinking. With no provider it applies to whichever of these the organization's default is. Refused for 'pulumi' and a named 'openai-chat' provider, and ignored on a run whose provider cannot reason. On creation, omitted, null, or empty uses the provider's; on update, omitted or null keeps the stored effort and empty returns to the provider's.
  final pulumi.Input<String?>? reasoningEffort,

  /// The RBAC role id the agent's tasks assume. With Agents-as-Team-Members enabled, creation with omitted/null or empty uses the feature's read-only default; on update, omitted/null preserves the existing role and empty selects that default. A role that does not exist in the organization is rejected with a 404.
  final pulumi.Input<String?>? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalMode': ?approvalMode,
      'avatar': ?avatar,
      'customInstructions': ?customInstructions,
      'definitionID': ?definitionID,
      'displayName': ?displayName,
      'enabledIntegrations': ?enabledIntegrations,
      'modelProvider': ?modelProvider,
      'name': ?name,
      'orgName': orgName,
      'permissionMode': ?permissionMode,
      'purpose': ?purpose,
      'reasoningEffort': ?reasoningEffort,
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalMode: pulumi.decodeOptionalInput(
        map['approvalMode'],
        pulumi.decodeString,
      ),
      avatar: pulumi.decodeOptionalInput(map['avatar'], pulumi.decodeString),
      customInstructions: pulumi.decodeOptionalInput(
        map['customInstructions'],
        pulumi.decodeString,
      ),
      definitionID: pulumi.decodeOptionalInput(
        map['definitionID'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabledIntegrations: pulumi.decodeOptionalInput(
        map['enabledIntegrations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      modelProvider: pulumi.decodeOptionalInput(
        map['modelProvider'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      permissionMode: pulumi.decodeOptionalInput(
        map['permissionMode'],
        pulumi.decodeString,
      ),
      purpose: pulumi.decodeOptionalInput(map['purpose'], pulumi.decodeString),
      reasoningEffort: pulumi.decodeOptionalInput(
        map['reasoningEffort'],
        pulumi.decodeString,
      ),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
    );
  }
}
