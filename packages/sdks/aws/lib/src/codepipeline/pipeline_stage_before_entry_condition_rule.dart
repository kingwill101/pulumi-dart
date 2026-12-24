// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_before_entry_condition_rule_rule_type_id.dart';

class const PipelineStageBeforeEntryConditionRule({
  /// The shell commands to run with your commands rule in CodePipeline. All commands are supported except multi-line formats.
  final pulumi.Input<List<String>?>? commands,

  /// The action configuration fields for the rule. Configurations options for rule types and providers can be found in the [Rule structure reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
  final pulumi.Input<Map<String, String>?>? configuration,

  /// The list of the input artifacts fields for the rule, such as specifying an input file for the rule.
  final pulumi.Input<List<String>?>? inputArtifacts,

  /// The name of the rule that is created for the condition, such as `VariableCheck`.
  required final pulumi.Input<String> name,

  /// The Region for the condition associated with the rule.
  final pulumi.Input<String?>? region,

  /// The pipeline role ARN associated with the rule.
  final pulumi.Input<String?>? roleArn,

  /// The ID for the rule type, which is made up of the combined values for `category`, `owner`, `provider`, and `version`. Defined as an `ruleTypeId` block below.
  required final pulumi.Input<PipelineStageBeforeEntryConditionRuleRuleTypeId>
  ruleTypeId,

  /// The action timeout for the rule.
  final pulumi.Input<int?>? timeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'configuration': ?configuration,
      'inputArtifacts': ?inputArtifacts,
      'name': name,
      'region': ?region,
      'roleArn': ?roleArn,
      'ruleTypeId':
          pulumi.Input.mapInputValue<
            PipelineStageBeforeEntryConditionRuleRuleTypeId,
            Map<String, dynamic>
          >(ruleTypeId, (value) => value.toMap()),
      'timeoutInMinutes': ?timeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      inputArtifacts: pulumi.decodeOptionalInput(
        map['inputArtifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      ruleTypeId: pulumi.decodeObjectInput(
        map['ruleTypeId'],
        PipelineStageBeforeEntryConditionRuleRuleTypeId.fromMap,
      ),
      timeoutInMinutes: pulumi.decodeOptionalInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
