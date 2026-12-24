// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The decay curve automated stopping rule builds a Gaussian Process Regressor to predict the final objective value of a Trial based on the already completed Trials and the intermediate measurements of the current Trial. Early stopping is requested for the current Trial if there is very low probability to exceed the optimal value found so far.
class const GoogleCloudAiplatformV1beta1StudySpecDecayCurveAutomatedStoppingSpecResponse({
  /// True if Measurement.elapsed_duration is used as the x-axis of each Trials Decay Curve. Otherwise, Measurement.step_count will be used as the x-axis.
  required final pulumi.Input<bool> useElapsedDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'useElapsedDuration': useElapsedDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useElapsedDuration: pulumi.decodeInput(
        map['useElapsedDuration'],
        pulumi.decodeBool,
      ),
    );
  }
}
