// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagePipelineSchedule({
  /// Condition when the pipeline should trigger a new image build.
  required final pulumi.Input<String> pipelineExecutionStartCondition,

  /// Cron expression of how often the pipeline start condition is evaluated.
  required final pulumi.Input<String> scheduleExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineExecutionStartCondition': pipelineExecutionStartCondition,
      'scheduleExpression': scheduleExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineExecutionStartCondition: pulumi.decodeInput(
        map['pipelineExecutionStartCondition'],
        pulumi.decodeString,
      ),
      scheduleExpression: pulumi.decodeInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
