// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleRetentionPeriod({
  /// Unit of time in which the retention period is measured. Currently, only DAYS is supported.
  required final pulumi.Input<String> retentionPeriodUnit,

  /// Period value for which the retention rule is to retain resources. The period is measured using the unit specified for RetentionPeriodUnit.
  required final pulumi.Input<int> retentionPeriodValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPeriodUnit': retentionPeriodUnit,
      'retentionPeriodValue': retentionPeriodValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPeriodUnit: pulumi.decodeInput(
        map['retentionPeriodUnit'],
        pulumi.decodeString,
      ),
      retentionPeriodValue: pulumi.decodeInput(
        map['retentionPeriodValue'],
        pulumi.decodeInt,
      ),
    );
  }
}
