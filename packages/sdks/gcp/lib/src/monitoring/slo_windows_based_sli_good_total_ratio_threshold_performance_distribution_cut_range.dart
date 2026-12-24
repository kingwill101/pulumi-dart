// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SloWindowsBasedSliGoodTotalRatioThresholdPerformanceDistributionCutRange({
  /// max value for the range (inclusive). If not given,
  /// will be set to "infinity", defining an open range
  /// "&gt;= range.min"
  final pulumi.Input<double?>? max,

  /// Min value for the range (inclusive). If not given,
  /// will be set to "-infinity", defining an open range
  /// "&lt; range.max"
  final pulumi.Input<double?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeNumber),
    );
  }
}
