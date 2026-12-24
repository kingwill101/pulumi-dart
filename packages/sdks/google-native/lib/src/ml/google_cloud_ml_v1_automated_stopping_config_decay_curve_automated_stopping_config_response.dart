// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfigResponse({
  /// If true, measurement.elapsed_time is used as the x-axis of each Trials Decay Curve. Otherwise, Measurement.steps will be used as the x-axis.
  required final pulumi.Input<bool> useElapsedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'useElapsedTime': useElapsedTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useElapsedTime: pulumi.decodeInput(
        map['useElapsedTime'],
        pulumi.decodeBool,
      ),
    );
  }
}
