// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_model_bedrock_model_performance_config.dart';

class const EvaluationJobInferenceConfigModelBedrockModel({
  /// JSON-formatted string of inference parameters for the model.
  final pulumi.Input<String?>? inferenceParams,

  /// Identifier of the Amazon Bedrock model, or inference profile, used for inference.
  required final pulumi.Input<String> modelIdentifier,

  /// Model's performance settings. See `performanceConfig` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigModelBedrockModelPerformanceConfig?
  >?
  performanceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceParams': ?inferenceParams,
      'modelIdentifier': modelIdentifier,
      'performanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigModelBedrockModelPerformanceConfig,
            Map<String, dynamic>
          >(performanceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceParams: pulumi.decodeOptionalInput(
        map['inferenceParams'],
        pulumi.decodeString,
      ),
      modelIdentifier: pulumi.decodeInput(
        map['modelIdentifier'],
        pulumi.decodeString,
      ),
      performanceConfig: pulumi.decodeOptionalObjectInput(
        map['performanceConfig'],
        EvaluationJobInferenceConfigModelBedrockModelPerformanceConfig.fromMap,
      ),
    );
  }
}
