// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_source.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_source.dart';
import 'google_cloud_aiplatform_v1beta1_sampling_strategy.dart';

/// Training Dataset information.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingDataset({
  /// The BigQuery table of the unmanaged Dataset used to train this Model.
  final pulumi.Input<GoogleCloudAiplatformV1beta1BigQuerySource?>?
  bigquerySource,

  /// Data format of the dataset, only applicable if the input is from Google Cloud Storage. The possible formats are: "tf-record" The source file is a TFRecord file. "csv" The source file is a CSV file. "jsonl" The source file is a JSONL file.
  final pulumi.Input<String?>? dataFormat,

  /// The resource name of the Dataset used to train this Model.
  final pulumi.Input<String?>? dataset,

  /// The Google Cloud Storage uri of the unmanaged Dataset used to train this Model.
  final pulumi.Input<GoogleCloudAiplatformV1beta1GcsSource?>? gcsSource,

  /// Strategy to sample data from Training Dataset. If not set, we process the whole dataset.
  final pulumi.Input<GoogleCloudAiplatformV1beta1SamplingStrategy?>?
  loggingSamplingStrategy,

  /// The target field name the model is to predict. This field will be excluded when doing Predict and (or) Explain for the training data.
  final pulumi.Input<String?>? targetField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigquerySource':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1BigQuerySource,
            Map<String, dynamic>
          >(bigquerySource, (value) => value.toMap()),
      'dataFormat': ?dataFormat,
      'dataset': ?dataset,
      'gcsSource':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1GcsSource,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
      'loggingSamplingStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1SamplingStrategy,
            Map<String, dynamic>
          >(loggingSamplingStrategy, (value) => value.toMap()),
      'targetField': ?targetField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigquerySource: pulumi.decodeOptionalObjectInput(
        map['bigquerySource'],
        GoogleCloudAiplatformV1beta1BigQuerySource.fromMap,
      ),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      gcsSource: pulumi.decodeOptionalObjectInput(
        map['gcsSource'],
        GoogleCloudAiplatformV1beta1GcsSource.fromMap,
      ),
      loggingSamplingStrategy: pulumi.decodeOptionalObjectInput(
        map['loggingSamplingStrategy'],
        GoogleCloudAiplatformV1beta1SamplingStrategy.fromMap,
      ),
      targetField: pulumi.decodeOptionalInput(
        map['targetField'],
        pulumi.decodeString,
      ),
    );
  }
}
