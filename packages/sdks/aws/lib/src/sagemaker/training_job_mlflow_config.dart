// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobMlflowConfig({
  /// Name of the MLflow experiment.
  final pulumi.Input<String?>? mlflowExperimentName,

  /// ARN of the MLflow tracking server.
  required final pulumi.Input<String> mlflowResourceArn,

  /// Name of the MLflow run.
  final pulumi.Input<String?>? mlflowRunName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mlflowExperimentName': ?mlflowExperimentName,
      'mlflowResourceArn': mlflowResourceArn,
      'mlflowRunName': ?mlflowRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mlflowExperimentName: pulumi.decodeOptionalInput(
        map['mlflowExperimentName'],
        pulumi.decodeString,
      ),
      mlflowResourceArn: pulumi.decodeInput(
        map['mlflowResourceArn'],
        pulumi.decodeString,
      ),
      mlflowRunName: pulumi.decodeOptionalInput(
        map['mlflowRunName'],
        pulumi.decodeString,
      ),
    );
  }
}
