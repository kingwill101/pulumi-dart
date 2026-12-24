// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An observed value of a metric.
class const GoogleCloudMlV1HyperparameterOutputHyperparameterMetric({
  /// The objective value at this training step.
  final pulumi.Input<double?>? objectiveValue,

  /// The global training step for this metric.
  final pulumi.Input<String?>? trainingStep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectiveValue': ?objectiveValue,
      'trainingStep': ?trainingStep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectiveValue: pulumi.decodeOptionalInput(
        map['objectiveValue'],
        pulumi.decodeNumber,
      ),
      trainingStep: pulumi.decodeOptionalInput(
        map['trainingStep'],
        pulumi.decodeString,
      ),
    );
  }
}
