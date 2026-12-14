// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold {
  /// Number of days an object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `years`.
  final pulumi.Input<int?>? days;
  /// Number of years an object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `days`.
  ///
  /// &gt; **NOTE:** Objects created in the bucket inherit an active event hold even when their own configuration does not mention Object Lock.
  final pulumi.Input<int?>? years;

  /// Creates a new [BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold].
  /// [days] Number of days an object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `years`.
  /// [years] Number of years an object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `days`.
  const BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold({
    this.days,
    this.years,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'years': ?years,
    };
  }

  factory BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold.fromMap(Map<String, dynamic> map) {
    return BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold(
      days: (() { final guardedValue = map['days']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      years: (() { final guardedValue = map['years']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
