// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_sample_config.dart';
import 'google_cloud_aiplatform_v1beta1_training_config.dart';

/// Parameters that configure the active learning pipeline. Active learning will label the data incrementally by several iterations. For every iteration, it will select a batch of data based on the sampling strategy.
class const GoogleCloudAiplatformV1beta1ActiveLearningConfig({
  /// Max number of human labeled DataItems.
  final pulumi.Input<String?>? maxDataItemCount,

  /// Max percent of total DataItems for human labeling.
  final pulumi.Input<int?>? maxDataItemPercentage,

  /// Active learning data sampling config. For every active learning labeling iteration, it will select a batch of data based on the sampling strategy.
  final pulumi.Input<GoogleCloudAiplatformV1beta1SampleConfig?>? sampleConfig,

  /// CMLE training config. For every active learning labeling iteration, system will train a machine learning model on CMLE. The trained model will be used by data sampling algorithm to select DataItems.
  final pulumi.Input<GoogleCloudAiplatformV1beta1TrainingConfig?>?
  trainingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDataItemCount': ?maxDataItemCount,
      'maxDataItemPercentage': ?maxDataItemPercentage,
      'sampleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1SampleConfig,
            Map<String, dynamic>
          >(sampleConfig, (value) => value.toMap()),
      'trainingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1TrainingConfig,
            Map<String, dynamic>
          >(trainingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDataItemCount: pulumi.decodeOptionalInput(
        map['maxDataItemCount'],
        pulumi.decodeString,
      ),
      maxDataItemPercentage: pulumi.decodeOptionalInput(
        map['maxDataItemPercentage'],
        pulumi.decodeInt,
      ),
      sampleConfig: pulumi.decodeOptionalObjectInput(
        map['sampleConfig'],
        GoogleCloudAiplatformV1beta1SampleConfig.fromMap,
      ),
      trainingConfig: pulumi.decodeOptionalObjectInput(
        map['trainingConfig'],
        GoogleCloudAiplatformV1beta1TrainingConfig.fromMap,
      ),
    );
  }
}
