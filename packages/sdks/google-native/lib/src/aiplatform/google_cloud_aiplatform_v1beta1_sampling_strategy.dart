// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_sampling_strategy_random_sample_config.dart';

/// Sampling Strategy for logging, can be for both training and prediction dataset.
class const GoogleCloudAiplatformV1beta1SamplingStrategy({
  /// Random sample config. Will support more sampling strategies later.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfig?
  >?
  randomSampleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'randomSampleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfig,
            Map<String, dynamic>
          >(randomSampleConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      randomSampleConfig: pulumi.decodeOptionalObjectInput(
        map['randomSampleConfig'],
        GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfig.fromMap,
      ),
    );
  }
}
