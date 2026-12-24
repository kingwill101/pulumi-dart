// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_source_response.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_source_response.dart';
import 'google_cloud_aiplatform_v1beta1_sampling_strategy_response.dart';

/// Training Dataset information.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingDatasetResponse({
  /// The BigQuery table of the unmanaged Dataset used to train this Model.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1BigQuerySourceResponse
  >
  bigquerySource,

  /// Data format of the dataset, only applicable if the input is from Google Cloud Storage. The possible formats are: "tf-record" The source file is a TFRecord file. "csv" The source file is a CSV file. "jsonl" The source file is a JSONL file.
  required final pulumi.Input<String> dataFormat,

  /// The resource name of the Dataset used to train this Model.
  required final pulumi.Input<String> dataset,

  /// The Google Cloud Storage uri of the unmanaged Dataset used to train this Model.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1GcsSourceResponse>
  gcsSource,

  /// Strategy to sample data from Training Dataset. If not set, we process the whole dataset.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1SamplingStrategyResponse
  >
  loggingSamplingStrategy,

  /// The target field name the model is to predict. This field will be excluded when doing Predict and (or) Explain for the training data.
  required final pulumi.Input<String> targetField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigquerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1BigQuerySourceResponse,
            Map<String, dynamic>
          >(bigquerySource, (value) => value.toMap()),
      'dataFormat': dataFormat,
      'dataset': dataset,
      'gcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsSourceResponse,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
      'loggingSamplingStrategy':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1SamplingStrategyResponse,
            Map<String, dynamic>
          >(loggingSamplingStrategy, (value) => value.toMap()),
      'targetField': targetField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigquerySource: pulumi.decodeObjectInput(
        map['bigquerySource'],
        GoogleCloudAiplatformV1beta1BigQuerySourceResponse.fromMap,
      ),
      dataFormat: pulumi.decodeInput(map['dataFormat'], pulumi.decodeString),
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GoogleCloudAiplatformV1beta1GcsSourceResponse.fromMap,
      ),
      loggingSamplingStrategy: pulumi.decodeObjectInput(
        map['loggingSamplingStrategy'],
        GoogleCloudAiplatformV1beta1SamplingStrategyResponse.fromMap,
      ),
      targetField: pulumi.decodeInput(map['targetField'], pulumi.decodeString),
    );
  }
}
