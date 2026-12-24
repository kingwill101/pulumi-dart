// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_action.dart';
import 'google_cloud_contentwarehouse_v1_rule_trigger_type.dart';

/// Represents the rule for a content warehouse trigger.
class const GoogleCloudContentwarehouseV1Rule({
  /// List of actions that are executed when the rule is satisfied.
  final pulumi.Input<List<GoogleCloudContentwarehouseV1Action>?>? actions,

  /// Represents the conditional expression to be evaluated. Expression should evaluate to a boolean result. When the condition is true actions are executed. Example: user_role = "hsbc_role_1" AND doc.salary &gt; 20000
  final pulumi.Input<String?>? condition,

  /// Short description of the rule and its context.
  final pulumi.Input<String?>? description,

  /// ID of the rule. It has to be unique across all the examples. This is managed internally.
  final pulumi.Input<String?>? ruleId,

  /// Identifies the trigger type for running the policy.
  final pulumi.Input<GoogleCloudContentwarehouseV1RuleTriggerType?>?
  triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1Action>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1Action,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'condition': ?condition,
      'description': ?description,
      'ruleId': ?ruleId,
      'triggerType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1RuleTriggerType,
            String
          >(triggerType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1Action.fromMap,
        ),
      ),
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      triggerType: pulumi.decodeEnumOptionalInput(
        map['triggerType'],
        GoogleCloudContentwarehouseV1RuleTriggerType.fromValue,
      ),
    );
  }
}
