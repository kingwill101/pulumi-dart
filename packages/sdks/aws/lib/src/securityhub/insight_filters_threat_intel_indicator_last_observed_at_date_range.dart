// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightFiltersThreatIntelIndicatorLastObservedAtDateRange({
  /// A date range unit for the date filter. Valid values: `DAYS`.
  required final pulumi.Input<String> unit,

  /// A date range value for the date filter, provided as an Integer.
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'unit': unit, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
