// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_lock_rule_condition.dart';

class const GetR2BucketLockRule({
  /// Condition to apply a lock rule to an object for how long in seconds.
  required final pulumi.Input<GetR2BucketLockRuleCondition> condition,

  /// Whether or not this rule is in effect.
  required final pulumi.Input<bool> enabled,

  /// Unique identifier for this rule.
  required final pulumi.Input<String> id,

  /// Rule will only apply to objects/uploads in the bucket that start with the given prefix, an empty prefix can be provided to scope rule to all objects/uploads.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            GetR2BucketLockRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'enabled': enabled,
      'id': id,
      'prefix': prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GetR2BucketLockRuleCondition.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
