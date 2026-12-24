// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_before_entry_condition_rule.dart';

class const PipelineStageBeforeEntryCondition({
  /// The action to be done when the condition is met. For example, rolling back an execution for a failure condition. Possible values are `ROLLBACK`, `FAIL`, `RETRY` and `SKIP`.
  final pulumi.Input<String?>? result,

  /// The rules that make up the condition. Defined as a `rule` block below.
  required final pulumi.Input<List<PipelineStageBeforeEntryConditionRule>>
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': ?result,
      'rules':
          pulumi.Input.mapInputValue<
            List<PipelineStageBeforeEntryConditionRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineStageBeforeEntryConditionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineStageBeforeEntryConditionRule.fromMap,
        ),
      ),
    );
  }
}
