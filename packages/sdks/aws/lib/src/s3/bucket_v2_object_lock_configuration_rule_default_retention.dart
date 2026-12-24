// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2ObjectLockConfigurationRuleDefaultRetention({
  /// Number of days that you want to specify for the default retention period.
  final pulumi.Input<int?>? days,

  /// Default Object Lock retention mode you want to apply to new objects placed in this bucket. Valid values are `GOVERNANCE` and `COMPLIANCE`.
  required final pulumi.Input<String> mode,

  /// Number of years that you want to specify for the default retention period.
  final pulumi.Input<int?>? years,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'mode': mode, 'years': ?years};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      years: pulumi.decodeOptionalInput(map['years'], pulumi.decodeInt),
    );
  }
}
