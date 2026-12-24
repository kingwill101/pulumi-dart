// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_rule_item_action_response.dart';
import 'bucket_lifecycle_rule_item_condition_response.dart';

class const BucketLifecycleRuleItemResponse({
  /// The action to take.
  required final pulumi.Input<BucketLifecycleRuleItemActionResponse> action,

  /// The condition(s) under which the action will be taken.
  required final pulumi.Input<BucketLifecycleRuleItemConditionResponse>
  condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            BucketLifecycleRuleItemActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'condition':
          pulumi.Input.mapInputValue<
            BucketLifecycleRuleItemConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        BucketLifecycleRuleItemActionResponse.fromMap,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        BucketLifecycleRuleItemConditionResponse.fromMap,
      ),
    );
  }
}
