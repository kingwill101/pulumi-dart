// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_rule_action.dart';
import 'bucket_lifecycle_rule_condition.dart';

class const BucketLifecycleRule({
  /// The Lifecycle Rule's action configuration. A single block of this type is supported. Structure is documented below.
  required final pulumi.Input<BucketLifecycleRuleAction> action,

  /// The Lifecycle Rule's condition configuration. A single block of this type is supported. Structure is documented below.
  required final pulumi.Input<BucketLifecycleRuleCondition> condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            BucketLifecycleRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'condition':
          pulumi.Input.mapInputValue<
            BucketLifecycleRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        BucketLifecycleRuleAction.fromMap,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        BucketLifecycleRuleCondition.fromMap,
      ),
    );
  }
}
