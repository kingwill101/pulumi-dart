// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_object_lock_configuration_rule.dart';

class const BucketV2ObjectLockConfiguration({
  /// Whether this bucket has an Object Lock configuration enabled. Valid value is `Enabled`. Use the top-level argument `objectLockEnabled` instead.
  final pulumi.Input<String?>? objectLockEnabled,

  /// Object Lock rule in place for this bucket. See `object_lock_configuration.rule` Block below for details.
  final pulumi.Input<List<BucketV2ObjectLockConfigurationRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectLockEnabled': ?objectLockEnabled,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2ObjectLockConfigurationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ObjectLockConfigurationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectLockEnabled: pulumi.decodeOptionalInput(
        map['objectLockEnabled'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ObjectLockConfigurationRule.fromMap,
        ),
      ),
    );
  }
}
