// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_action_response.dart';

/// Represents the rule for a content warehouse trigger.
class const GoogleCloudContentwarehouseV1RuleResponse({
  /// List of actions that are executed when the rule is satisfied.
  required final pulumi.Input<List<GoogleCloudContentwarehouseV1ActionResponse>>
  actions,

  /// Represents the conditional expression to be evaluated. Expression should evaluate to a boolean result. When the condition is true actions are executed. Example: user_role = "hsbc_role_1" AND doc.salary &gt; 20000
  required final pulumi.Input<String> condition,

  /// Short description of the rule and its context.
  required final pulumi.Input<String> description,

  /// ID of the rule. It has to be unique across all the examples. This is managed internally.
  required final pulumi.Input<String> ruleId,

  /// Identifies the trigger type for running the policy.
  required final pulumi.Input<String> triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContentwarehouseV1ActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1ActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'condition': condition,
      'description': description,
      'ruleId': ruleId,
      'triggerType': triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1ActionResponse.fromMap,
        ),
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
    );
  }
}
