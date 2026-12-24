// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_lock_rule_condition.dart';

class const R2BucketLockRule({
  /// Condition to apply a lock rule to an object for how long in seconds.
  required final pulumi.Input<R2BucketLockRuleCondition> condition,

  /// Whether or not this rule is in effect.
  required final pulumi.Input<bool> enabled,

  /// Unique identifier for this rule.
  required final pulumi.Input<String> id,

  /// Rule will only apply to objects/uploads in the bucket that start with the given prefix, an empty prefix can be provided to scope rule to all objects/uploads.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            R2BucketLockRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'enabled': enabled,
      'id': id,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        R2BucketLockRuleCondition.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
