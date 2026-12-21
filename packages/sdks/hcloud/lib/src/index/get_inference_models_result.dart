// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_inference_models_inference_model.dart';

/// Result data returned by getInferenceModels.
class GetInferenceModelsResult {
  final List<GetInferenceModelsInferenceModel>? inferenceModels;

  /// Creates a new [GetInferenceModelsResult].
  /// [inferenceModels] Optional.
  const GetInferenceModelsResult({
    this.inferenceModels,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceModels': ?(() { final guardedValue = inferenceModels; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetInferenceModelsInferenceModel, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
    };
  }

  factory GetInferenceModelsResult.fromMap(Map<String, dynamic> map) {
    return GetInferenceModelsResult(
      inferenceModels: (() { final guardedValue = map['inferenceModels']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetInferenceModelsInferenceModel>(guardedValue, (value) => GetInferenceModelsInferenceModel.fromMap((value as Map).cast<String, dynamic>())); })(),
    );
  }
}
