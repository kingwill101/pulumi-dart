// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_object_lock_configuration_rule.dart';

class const BucketObjectLockConfiguration({
  /// Whether this bucket has an Object Lock configuration enabled. Valid value is `Enabled`. Use the top-level argument `objectLockEnabled` instead.
  final pulumi.Input<String?>? objectLockEnabled,

  /// Object Lock rule in place for this bucket. See `object_lock_configuration.rule` Block below for details.
  final pulumi.Input<BucketObjectLockConfigurationRule?>? rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectLockEnabled': ?objectLockEnabled,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectLockConfigurationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectLockEnabled: pulumi.decodeOptionalInput(
        map['objectLockEnabled'],
        pulumi.decodeString,
      ),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        BucketObjectLockConfigurationRule.fromMap,
      ),
    );
  }
}
