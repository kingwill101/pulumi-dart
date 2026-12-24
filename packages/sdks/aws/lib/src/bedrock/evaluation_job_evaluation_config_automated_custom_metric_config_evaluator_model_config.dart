// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_custom_metric_config_evaluator_model_config_bedrock_evaluator_model.dart';

class const EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfig({
  /// Evaluator model. See `bedrockEvaluatorModel` Block below.
  required final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfigBedrockEvaluatorModel
  >
  bedrockEvaluatorModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockEvaluatorModel':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfigBedrockEvaluatorModel,
            Map<String, dynamic>
          >(bedrockEvaluatorModel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockEvaluatorModel: pulumi.decodeObjectInput(
        map['bedrockEvaluatorModel'],
        EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfigBedrockEvaluatorModel
            .fromMap,
      ),
    );
  }
}
