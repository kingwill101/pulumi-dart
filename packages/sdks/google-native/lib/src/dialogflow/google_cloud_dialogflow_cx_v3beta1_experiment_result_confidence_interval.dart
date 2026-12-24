// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A confidence interval is a range of possible values for the experiment objective you are trying to measure.
class const GoogleCloudDialogflowCxV3beta1ExperimentResultConfidenceInterval({
  /// The confidence level used to construct the interval, i.e. there is X% chance that the true value is within this interval.
  final pulumi.Input<double?>? confidenceLevel,

  /// Lower bound of the interval.
  final pulumi.Input<double?>? lowerBound,

  /// The percent change between an experiment metric's value and the value for its control.
  final pulumi.Input<double?>? ratio,

  /// Upper bound of the interval.
  final pulumi.Input<double?>? upperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceLevel': ?confidenceLevel,
      'lowerBound': ?lowerBound,
      'ratio': ?ratio,
      'upperBound': ?upperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceLevel: pulumi.decodeOptionalInput(
        map['confidenceLevel'],
        pulumi.decodeNumber,
      ),
      lowerBound: pulumi.decodeOptionalInput(
        map['lowerBound'],
        pulumi.decodeNumber,
      ),
      ratio: pulumi.decodeOptionalInput(map['ratio'], pulumi.decodeNumber),
      upperBound: pulumi.decodeOptionalInput(
        map['upperBound'],
        pulumi.decodeNumber,
      ),
    );
  }
}
