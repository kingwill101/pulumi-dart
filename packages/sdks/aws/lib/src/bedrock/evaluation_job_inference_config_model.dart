// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_model_bedrock_model.dart';
import 'evaluation_job_inference_config_model_precomputed_inference_source.dart';

class const EvaluationJobInferenceConfigModel({
  /// Amazon Bedrock model. See `bedrockModel` Block below.
  final pulumi.Input<EvaluationJobInferenceConfigModelBedrockModel?>?
  bedrockModel,

  /// Model where you provide your own precomputed inference response data. See `precomputedInferenceSource` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigModelPrecomputedInferenceSource?
  >?
  precomputedInferenceSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockModel':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigModelBedrockModel,
            Map<String, dynamic>
          >(bedrockModel, (value) => value.toMap()),
      'precomputedInferenceSource':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigModelPrecomputedInferenceSource,
            Map<String, dynamic>
          >(precomputedInferenceSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockModel: pulumi.decodeOptionalObjectInput(
        map['bedrockModel'],
        EvaluationJobInferenceConfigModelBedrockModel.fromMap,
      ),
      precomputedInferenceSource: pulumi.decodeOptionalObjectInput(
        map['precomputedInferenceSource'],
        EvaluationJobInferenceConfigModelPrecomputedInferenceSource.fromMap,
      ),
    );
  }
}
