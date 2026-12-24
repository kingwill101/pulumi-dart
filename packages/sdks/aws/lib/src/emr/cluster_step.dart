// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_step_hadoop_jar_step.dart';

class const ClusterStep({
  /// Action to take if the step fails. Valid values: `TERMINATE_JOB_FLOW`, `TERMINATE_CLUSTER`, `CANCEL_AND_WAIT`, and `CONTINUE`
  required final pulumi.Input<String> actionOnFailure,

  /// JAR file used for the step. See below.
  required final pulumi.Input<ClusterStepHadoopJarStep> hadoopJarStep,

  /// Name of the step.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionOnFailure': actionOnFailure,
      'hadoopJarStep':
          pulumi.Input.mapInputValue<
            ClusterStepHadoopJarStep,
            Map<String, dynamic>
          >(hadoopJarStep, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionOnFailure: pulumi.decodeInput(
        map['actionOnFailure'],
        pulumi.decodeString,
      ),
      hadoopJarStep: pulumi.decodeObjectInput(
        map['hadoopJarStep'],
        ClusterStepHadoopJarStep.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
