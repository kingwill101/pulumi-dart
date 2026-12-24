// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_condition_response.dart';

/// `PromoteRelease` rule will automatically promote a release from the current target to a specified target.
class const PromoteReleaseRuleResponse({
  /// Information around the state of the Automation rule.
  required final pulumi.Input<AutomationRuleConditionResponse> condition,

  /// Optional. The starting phase of the rollout created by this operation. Default to the first phase.
  required final pulumi.Input<String> destinationPhase,

  /// Optional. The ID of the stage in the pipeline to which this `Release` is deploying. If unspecified, default it to the next stage in the promotion flow. The value of this field could be one of the following: * The last segment of a target name. It only needs the ID to determine if the target is one of the stages in the promotion sequence defined in the pipeline. * "@next", the next target in the promotion sequence.
  required final pulumi.Input<String> destinationTargetId,

  /// Optional. How long the release need to be paused until being promoted to the next target.
  required final pulumi.Input<String> wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            AutomationRuleConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'destinationPhase': destinationPhase,
      'destinationTargetId': destinationTargetId,
      'wait': wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        AutomationRuleConditionResponse.fromMap,
      ),
      destinationPhase: pulumi.decodeInput(
        map['destinationPhase'],
        pulumi.decodeString,
      ),
      destinationTargetId: pulumi.decodeInput(
        map['destinationTargetId'],
        pulumi.decodeString,
      ),
      wait: pulumi.decodeInput(map['wait'], pulumi.decodeString),
    );
  }
}
