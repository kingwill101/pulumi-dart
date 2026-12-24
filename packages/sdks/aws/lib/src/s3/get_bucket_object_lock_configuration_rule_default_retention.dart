// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketObjectLockConfigurationRuleDefaultRetention({
  /// Default retention period in days.
  required final pulumi.Input<int> days,

  /// Default object lock retention mode. Valid values are `GOVERNANCE` and `COMPLIANCE`.
  required final pulumi.Input<String> mode,

  /// Default retention period in years.
  required final pulumi.Input<int> years,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': days, 'mode': mode, 'years': years};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeInput(map['days'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      years: pulumi.decodeInput(map['years'], pulumi.decodeInt),
    );
  }
}
