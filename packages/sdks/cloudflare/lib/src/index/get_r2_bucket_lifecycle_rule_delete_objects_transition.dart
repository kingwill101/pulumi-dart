// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_lifecycle_rule_delete_objects_transition_condition.dart';

class const GetR2BucketLifecycleRuleDeleteObjectsTransition({
  /// Condition for lifecycle transitions to apply after an object reaches an age in seconds.
  required final pulumi.Input<
    GetR2BucketLifecycleRuleDeleteObjectsTransitionCondition
  >
  condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            GetR2BucketLifecycleRuleDeleteObjectsTransitionCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GetR2BucketLifecycleRuleDeleteObjectsTransitionCondition.fromMap,
      ),
    );
  }
}
