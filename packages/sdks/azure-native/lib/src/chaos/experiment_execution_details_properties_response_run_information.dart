// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'step_status_response.dart';

/// The information of the experiment run.
class const ExperimentExecutionDetailsPropertiesResponseRunInformation({
  /// The steps of the experiment run.
  required final pulumi.Input<List<StepStatusResponse>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'steps':
          pulumi.Input.mapInputValue<
            List<StepStatusResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  StepStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, StepStatusResponse.fromMap),
      ),
    );
  }
}
