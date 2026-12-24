// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated.dart';
import 'evaluation_job_evaluation_config_human.dart';

class const EvaluationJobEvaluationConfig({
  /// Configuration for an automated evaluation job that computes metrics. See `automated` Block below.
  final pulumi.Input<EvaluationJobEvaluationConfigAutomated?>? automated,

  /// Configuration for an evaluation job that uses human workers. See `human` Block below.
  final pulumi.Input<EvaluationJobEvaluationConfigHuman?>? human,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automated':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigAutomated,
            Map<String, dynamic>
          >(automated, (value) => value.toMap()),
      'human':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigHuman,
            Map<String, dynamic>
          >(human, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automated: pulumi.decodeOptionalObjectInput(
        map['automated'],
        EvaluationJobEvaluationConfigAutomated.fromMap,
      ),
      human: pulumi.decodeOptionalObjectInput(
        map['human'],
        EvaluationJobEvaluationConfigHuman.fromMap,
      ),
    );
  }
}
