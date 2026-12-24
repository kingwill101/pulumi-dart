// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_lifecycle_rule_storage_class_transition_condition.dart';

class const R2BucketLifecycleRuleStorageClassTransition({
  /// Condition for lifecycle transitions to apply after an object reaches an age in seconds.
  required final pulumi.Input<
    R2BucketLifecycleRuleStorageClassTransitionCondition
  >
  condition,

  /// Available values: "InfrequentAccess".
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            R2BucketLifecycleRuleStorageClassTransitionCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'storageClass': storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        R2BucketLifecycleRuleStorageClassTransitionCondition.fromMap,
      ),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
