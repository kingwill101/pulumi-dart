// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_model_deployment_accelerator.dart';

class const GetDedicatedInferenceModelDeployment({
  /// The GPU accelerators allocated for this model deployment. Each element contains:
  required final pulumi.Input<
    List<GetDedicatedInferenceModelDeploymentAccelerator>
  >
  accelerators,

  /// The unique ID of the model.
  required final pulumi.Input<String> modelId,

  /// The provider of the model.
  required final pulumi.Input<String> modelProvider,

  /// The slug identifier for the model.
  required final pulumi.Input<String> modelSlug,

  /// The provider-specific model ID.
  required final pulumi.Input<String> providerModelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          pulumi.Input.mapInputValue<
            List<GetDedicatedInferenceModelDeploymentAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceModelDeploymentAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modelId': modelId,
      'modelProvider': modelProvider,
      'modelSlug': modelSlug,
      'providerModelId': providerModelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceModelDeploymentAccelerator.fromMap,
        ),
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      modelProvider: pulumi.decodeInput(
        map['modelProvider'],
        pulumi.decodeString,
      ),
      modelSlug: pulumi.decodeInput(map['modelSlug'], pulumi.decodeString),
      providerModelId: pulumi.decodeInput(
        map['providerModelId'],
        pulumi.decodeString,
      ),
    );
  }
}
