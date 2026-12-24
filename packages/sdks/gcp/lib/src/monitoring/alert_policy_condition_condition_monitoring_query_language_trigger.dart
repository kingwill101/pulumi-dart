// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionMonitoringQueryLanguageTrigger({
  /// The absolute number of time series
  /// that must fail the predicate for the
  /// condition to be triggered.
  final pulumi.Input<int?>? count,

  /// The percentage of time series that
  /// must fail the predicate for the
  /// condition to be triggered.
  final pulumi.Input<double?>? percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'percent': ?percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeNumber),
    );
  }
}
