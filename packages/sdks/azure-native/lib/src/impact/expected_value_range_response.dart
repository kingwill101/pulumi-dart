// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Max and Min Threshold values for the metric
class const ExpectedValueRangeResponse({
  /// Max threshold value for the metric
  required final pulumi.Input<double> max,

  /// Min threshold value for the metric
  required final pulumi.Input<double> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeInput(map['min'], pulumi.decodeNumber),
    );
  }
}
