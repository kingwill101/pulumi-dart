// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_lifecycle_rule_action.dart';
import 'get_bucket_lifecycle_rule_condition.dart';

class const GetBucketLifecycleRule({
  /// The Lifecycle Rule's action configuration. A single block of this type is supported.
  required final pulumi.Input<List<GetBucketLifecycleRuleAction>> actions,

  /// The Lifecycle Rule's condition configuration.
  required final pulumi.Input<List<GetBucketLifecycleRuleCondition>> conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetBucketLifecycleRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketLifecycleRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetBucketLifecycleRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketLifecycleRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketLifecycleRuleAction.fromMap,
        ),
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketLifecycleRuleCondition.fromMap,
        ),
      ),
    );
  }
}
