// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferenceGpuModelConfigGpuModelConfig({
  /// The GPU slugs that support this model.
  required final pulumi.Input<List<String>> gpuSlugs,

  /// Whether the model requires gated access (e.g. a HuggingFace token).
  required final pulumi.Input<bool> isModelGated,

  /// The human-readable name of the model.
  required final pulumi.Input<String> modelName,

  /// The slug identifier for the model.
  required final pulumi.Input<String> modelSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpuSlugs': gpuSlugs,
      'isModelGated': isModelGated,
      'modelName': modelName,
      'modelSlug': modelSlug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuSlugs: pulumi.decodeInput(
        map['gpuSlugs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isModelGated: pulumi.decodeInput(map['isModelGated'], pulumi.decodeBool),
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
      modelSlug: pulumi.decodeInput(map['modelSlug'], pulumi.decodeString),
    );
  }
}
