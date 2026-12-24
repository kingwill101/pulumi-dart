// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_playbook_instruction.dart';
import 'cx_playbook_llm_model_settings.dart';

/// {@template pulumi_diagflow_cx_playbook_cx_playbook_args_doc}
/// The set of arguments for CxPlaybook.
/// {@endtemplate}
/// {@macro pulumi_diagflow_cx_playbook_cx_playbook_args_doc}
class const CxPlaybookArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The human-readable name of the playbook, unique within an agent.
  required final pulumi.Input<String> displayName,

  /// High level description of the goal the playbook intend to accomplish. A goal should be concise since it's visible to other playbooks that may reference this playbook.
  required final pulumi.Input<String> goal,

  /// Instruction to accomplish target goal.
  /// Structure is documented below.
  final pulumi.Input<CxPlaybookInstruction?>? instruction,

  /// Llm model settings for the playbook.
  /// Structure is documented below.
  final pulumi.Input<CxPlaybookLlmModelSettings?>? llmModelSettings,

  /// The agent to create a Playbook for.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;.
  final pulumi.Input<String?>? parent,

  /// Type of the playbook.
  /// Possible values are: `PLAYBOOK_TYPE_UNSPECIFIED`, `TASK`, `ROUTINE`.
  final pulumi.Input<String?>? playbookType,

  /// The resource name of tools referenced by the current playbook in the instructions. If not provided explicitly, they are will be implied using the tool being referenced in goal and steps.
  final pulumi.Input<List<String>?>? referencedTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'goal': goal,
      'instruction':
          ?pulumi.Input.mapOptionalInputValue<
            CxPlaybookInstruction,
            Map<String, dynamic>
          >(instruction, (value) => value.toMap()),
      'llmModelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CxPlaybookLlmModelSettings,
            Map<String, dynamic>
          >(llmModelSettings, (value) => value.toMap()),
      'parent': ?parent,
      'playbookType': ?playbookType,
      'referencedTools': ?referencedTools,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      goal: pulumi.decodeInput(map['goal'], pulumi.decodeString),
      instruction: pulumi.decodeOptionalObjectInput(
        map['instruction'],
        CxPlaybookInstruction.fromMap,
      ),
      llmModelSettings: pulumi.decodeOptionalObjectInput(
        map['llmModelSettings'],
        CxPlaybookLlmModelSettings.fromMap,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      playbookType: pulumi.decodeOptionalInput(
        map['playbookType'],
        pulumi.decodeString,
      ),
      referencedTools: pulumi.decodeOptionalInput(
        map['referencedTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
