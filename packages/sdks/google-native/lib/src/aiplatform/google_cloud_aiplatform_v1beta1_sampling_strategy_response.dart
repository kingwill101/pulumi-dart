// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_sampling_strategy_random_sample_config_response.dart';

/// Sampling Strategy for logging, can be for both training and prediction dataset.
class const GoogleCloudAiplatformV1beta1SamplingStrategyResponse({
  /// Random sample config. Will support more sampling strategies later.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfigResponse
  >
  randomSampleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'randomSampleConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfigResponse,
            Map<String, dynamic>
          >(randomSampleConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      randomSampleConfig: pulumi.decodeObjectInput(
        map['randomSampleConfig'],
        GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfigResponse
            .fromMap,
      ),
    );
  }
}
