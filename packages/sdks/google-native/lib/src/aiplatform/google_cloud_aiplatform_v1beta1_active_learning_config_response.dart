// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_sample_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_training_config_response.dart';

/// Parameters that configure the active learning pipeline. Active learning will label the data incrementally by several iterations. For every iteration, it will select a batch of data based on the sampling strategy.
class const GoogleCloudAiplatformV1beta1ActiveLearningConfigResponse({
  /// Max number of human labeled DataItems.
  required final pulumi.Input<String> maxDataItemCount,

  /// Max percent of total DataItems for human labeling.
  required final pulumi.Input<int> maxDataItemPercentage,

  /// Active learning data sampling config. For every active learning labeling iteration, it will select a batch of data based on the sampling strategy.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1SampleConfigResponse>
  sampleConfig,

  /// CMLE training config. For every active learning labeling iteration, system will train a machine learning model on CMLE. The trained model will be used by data sampling algorithm to select DataItems.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1TrainingConfigResponse
  >
  trainingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDataItemCount': maxDataItemCount,
      'maxDataItemPercentage': maxDataItemPercentage,
      'sampleConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1SampleConfigResponse,
            Map<String, dynamic>
          >(sampleConfig, (value) => value.toMap()),
      'trainingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1TrainingConfigResponse,
            Map<String, dynamic>
          >(trainingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDataItemCount: pulumi.decodeInput(
        map['maxDataItemCount'],
        pulumi.decodeString,
      ),
      maxDataItemPercentage: pulumi.decodeInput(
        map['maxDataItemPercentage'],
        pulumi.decodeInt,
      ),
      sampleConfig: pulumi.decodeObjectInput(
        map['sampleConfig'],
        GoogleCloudAiplatformV1beta1SampleConfigResponse.fromMap,
      ),
      trainingConfig: pulumi.decodeObjectInput(
        map['trainingConfig'],
        GoogleCloudAiplatformV1beta1TrainingConfigResponse.fromMap,
      ),
    );
  }
}
