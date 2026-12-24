// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketObjectLockConfigurationV2RuleDefaultRetentionDefaultEventHold({
  /// Number of days an object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `years`.
  final pulumi.Input<int?>? days,

  /// Number of years an object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `days`.
  ///
  /// &gt; **NOTE:** Objects created in the bucket inherit an active event hold even when their own configuration does not mention Object Lock.
  final pulumi.Input<int?>? years,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'years': ?years};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      years: pulumi.decodeOptionalInput(map['years'], pulumi.decodeInt),
    );
  }
}
