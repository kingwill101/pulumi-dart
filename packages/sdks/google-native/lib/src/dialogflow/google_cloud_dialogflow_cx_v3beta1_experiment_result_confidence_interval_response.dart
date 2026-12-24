// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A confidence interval is a range of possible values for the experiment objective you are trying to measure.
class const GoogleCloudDialogflowCxV3beta1ExperimentResultConfidenceIntervalResponse({
  /// The confidence level used to construct the interval, i.e. there is X% chance that the true value is within this interval.
  required final pulumi.Input<double> confidenceLevel,

  /// Lower bound of the interval.
  required final pulumi.Input<double> lowerBound,

  /// The percent change between an experiment metric's value and the value for its control.
  required final pulumi.Input<double> ratio,

  /// Upper bound of the interval.
  required final pulumi.Input<double> upperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceLevel': confidenceLevel,
      'lowerBound': lowerBound,
      'ratio': ratio,
      'upperBound': upperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceLevel: pulumi.decodeInput(
        map['confidenceLevel'],
        pulumi.decodeNumber,
      ),
      lowerBound: pulumi.decodeInput(map['lowerBound'], pulumi.decodeNumber),
      ratio: pulumi.decodeInput(map['ratio'], pulumi.decodeNumber),
      upperBound: pulumi.decodeInput(map['upperBound'], pulumi.decodeNumber),
    );
  }
}
