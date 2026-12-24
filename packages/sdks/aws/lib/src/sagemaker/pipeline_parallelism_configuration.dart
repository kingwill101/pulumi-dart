// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineParallelismConfiguration({
  /// The max number of steps that can be executed in parallel.
  required final pulumi.Input<int> maxParallelExecutionSteps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxParallelExecutionSteps': maxParallelExecutionSteps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxParallelExecutionSteps: pulumi.decodeInput(
        map['maxParallelExecutionSteps'],
        pulumi.decodeInt,
      ),
    );
  }
}
