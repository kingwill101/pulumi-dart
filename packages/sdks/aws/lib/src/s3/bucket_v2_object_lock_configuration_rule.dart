// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_object_lock_configuration_rule_default_retention.dart';

class const BucketV2ObjectLockConfigurationRule({
  /// Default retention period that you want to apply to new objects placed in this bucket. See `defaultRetention` Block below for details.
  required final pulumi.Input<
    List<BucketV2ObjectLockConfigurationRuleDefaultRetention>
  >
  defaultRetentions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRetentions':
          pulumi.Input.mapInputValue<
            List<BucketV2ObjectLockConfigurationRuleDefaultRetention>,
            List<Map<String, dynamic>>
          >(
            defaultRetentions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ObjectLockConfigurationRuleDefaultRetention,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRetentions: pulumi.decodeInput(
        map['defaultRetentions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ObjectLockConfigurationRuleDefaultRetention.fromMap,
        ),
      ),
    );
  }
}
