// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_object_lock_configuration_v2_rule_default_retention_default_event_hold.dart';

class const BucketObjectLockConfigurationV2RuleDefaultRetention({
  /// Number of days that you want to specify for the default retention period. Conflicts with `years`.
  final pulumi.Input<int?>? days,

  /// Configuration block for an event hold applied automatically to new objects placed in the bucket. See below.
  final pulumi.Input<
    BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold?
  >?
  defaultEventHold,

  /// Default Object Lock retention mode you want to apply to new objects placed in the specified bucket. Valid values: `COMPLIANCE`, `GOVERNANCE`.
  final pulumi.Input<String?>? mode,

  /// Number of years that you want to specify for the default retention period. Conflicts with `days`.
  ///
  /// &gt; **NOTE:** Either `days` or `years` is required unless `defaultEventHold` is set. When a retention period and `defaultEventHold` are both set, the retention period must be greater than or equal to the event hold duration.
  final pulumi.Input<int?>? years,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'defaultEventHold':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold,
            Map<String, dynamic>
          >(defaultEventHold, (value) => value.toMap()),
      'mode': ?mode,
      'years': ?years,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      defaultEventHold: pulumi.decodeOptionalObjectInput(
        map['defaultEventHold'],
        BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold
            .fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      years: pulumi.decodeOptionalInput(map['years'], pulumi.decodeInt),
    );
  }
}
