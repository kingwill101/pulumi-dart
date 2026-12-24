// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_lifecycle_rule_abort_multipart_uploads_transition_condition.dart';

class const GetR2BucketLifecycleRuleAbortMultipartUploadsTransition({
  /// Condition for lifecycle transitions to apply after an object reaches an age in seconds.
  required final pulumi.Input<
    GetR2BucketLifecycleRuleAbortMultipartUploadsTransitionCondition
  >
  condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            GetR2BucketLifecycleRuleAbortMultipartUploadsTransitionCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GetR2BucketLifecycleRuleAbortMultipartUploadsTransitionCondition
            .fromMap,
      ),
    );
  }
}
