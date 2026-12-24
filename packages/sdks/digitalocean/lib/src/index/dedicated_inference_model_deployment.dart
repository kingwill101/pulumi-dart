// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_inference_model_deployment_accelerator.dart';

class const DedicatedInferenceModelDeployment({
  /// The GPU accelerators to allocate for this model deployment. Each `accelerators` block supports:
  required final pulumi.Input<
    List<DedicatedInferenceModelDeploymentAccelerator>
  >
  accelerators,

  /// The unique ID of the model.
  final pulumi.Input<String?>? modelId,

  /// The provider of the model (e.g. `digitalocean`, `huggingface`).
  required final pulumi.Input<String> modelProvider,

  /// The slug identifier for the model to deploy.
  required final pulumi.Input<String> modelSlug,

  /// The provider-specific model ID. Required when modelProvider is 'hugging_face', optional for 'modelcatalog'.
  final pulumi.Input<String?>? providerModelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          pulumi.Input.mapInputValue<
            List<DedicatedInferenceModelDeploymentAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  DedicatedInferenceModelDeploymentAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modelId': ?modelId,
      'modelProvider': modelProvider,
      'modelSlug': modelSlug,
      'providerModelId': ?providerModelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          DedicatedInferenceModelDeploymentAccelerator.fromMap,
        ),
      ),
      modelId: pulumi.decodeOptionalInput(map['modelId'], pulumi.decodeString),
      modelProvider: pulumi.decodeInput(
        map['modelProvider'],
        pulumi.decodeString,
      ),
      modelSlug: pulumi.decodeInput(map['modelSlug'], pulumi.decodeString),
      providerModelId: pulumi.decodeOptionalInput(
        map['providerModelId'],
        pulumi.decodeString,
      ),
    );
  }
}
