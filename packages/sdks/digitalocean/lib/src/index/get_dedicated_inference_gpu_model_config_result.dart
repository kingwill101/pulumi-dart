// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_gpu_model_config_gpu_model_config.dart';

/// Result data returned by getDedicatedInferenceGpuModelConfig.
class const GetDedicatedInferenceGpuModelConfigResult({
  /// The list of supported GPU and model combinations. Each element contains:
  final List<GetDedicatedInferenceGpuModelConfigGpuModelConfig>?
  gpuModelConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpuModelConfigs': ?switch (gpuModelConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceGpuModelConfigGpuModelConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuModelConfigs: pulumi.decodeOptional(
        map['gpuModelConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceGpuModelConfigGpuModelConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
