// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_evaluator_model_config_bedrock_evaluator_model.dart';

class const EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfig({
  /// Evaluator model. See `bedrockEvaluatorModel` Block below.
  required final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfigBedrockEvaluatorModel
  >
  bedrockEvaluatorModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockEvaluatorModel':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfigBedrockEvaluatorModel,
            Map<String, dynamic>
          >(bedrockEvaluatorModel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockEvaluatorModel: pulumi.decodeObjectInput(
        map['bedrockEvaluatorModel'],
        EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfigBedrockEvaluatorModel
            .fromMap,
      ),
    );
  }
}
