// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_models_inference_model.dart';

/// Result data returned by getInferenceModels.
class const GetInferenceModelsResult({
  final List<GetInferenceModelsInferenceModel>? inferenceModels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceModels': ?switch (inferenceModels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInferenceModelsInferenceModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceModels: pulumi.decodeOptional(
        map['inferenceModels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInferenceModelsInferenceModel.fromMap,
        ),
      ),
    );
  }
}
