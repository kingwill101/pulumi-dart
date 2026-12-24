// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_rule_item_action.dart';
import 'bucket_lifecycle_rule_item_condition.dart';

class const BucketLifecycleRuleItem({
  /// The action to take.
  final pulumi.Input<BucketLifecycleRuleItemAction?>? action,

  /// The condition(s) under which the action will be taken.
  final pulumi.Input<BucketLifecycleRuleItemCondition?>? condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleRuleItemAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleRuleItemCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        BucketLifecycleRuleItemAction.fromMap,
      ),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        BucketLifecycleRuleItemCondition.fromMap,
      ),
    );
  }
}
