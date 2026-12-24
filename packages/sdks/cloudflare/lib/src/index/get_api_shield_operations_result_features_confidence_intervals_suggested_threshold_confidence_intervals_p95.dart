// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95({
  /// Lower bound for percentile estimate
  required final pulumi.Input<double> lower,

  /// Upper bound for percentile estimate
  required final pulumi.Input<double> upper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lower': lower, 'upper': upper};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lower: pulumi.decodeInput(map['lower'], pulumi.decodeNumber),
      upper: pulumi.decodeInput(map['upper'], pulumi.decodeNumber),
    );
  }
}
