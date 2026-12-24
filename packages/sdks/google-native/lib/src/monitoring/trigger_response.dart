// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how many time series must fail a predicate to trigger a condition. If not specified, then a {count: 1} trigger is used.
class const TriggerResponse({
  /// The absolute number of time series that must fail the predicate for the condition to be triggered.
  required final pulumi.Input<int> count,

  /// The percentage of time series that must fail the predicate for the condition to be triggered.
  required final pulumi.Input<double> percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'percent': percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeNumber),
    );
  }
}
