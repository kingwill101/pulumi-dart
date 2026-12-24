// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_big_query_source_response.dart';
import 'google_cloud_datalabeling_v1beta1_classification_metadata_response.dart';
import 'google_cloud_datalabeling_v1beta1_gcs_source_response.dart';
import 'google_cloud_datalabeling_v1beta1_text_metadata_response.dart';

/// The configuration of input data, including data type, location, etc.
class const GoogleCloudDatalabelingV1beta1InputConfigResponse({
  /// Optional. The type of annotation to be performed on this data. You must specify this field if you are using this InputConfig in an EvaluationJob.
  required final pulumi.Input<String> annotationType,

  /// Source located in BigQuery. You must specify this field if you are using this InputConfig in an EvaluationJob.
  required final pulumi.Input<
    GoogleCloudDatalabelingV1beta1BigQuerySourceResponse
  >
  bigquerySource,

  /// Optional. Metadata about annotations for the input. You must specify this field if you are using this InputConfig in an EvaluationJob for a model version that performs classification.
  required final pulumi.Input<
    GoogleCloudDatalabelingV1beta1ClassificationMetadataResponse
  >
  classificationMetadata,

  /// Data type must be specifed when user tries to import data.
  required final pulumi.Input<String> dataType,

  /// Source located in Cloud Storage.
  required final pulumi.Input<GoogleCloudDatalabelingV1beta1GcsSourceResponse>
  gcsSource,

  /// Required for text import, as language code must be specified.
  required final pulumi.Input<
    GoogleCloudDatalabelingV1beta1TextMetadataResponse
  >
  textMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationType': annotationType,
      'bigquerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudDatalabelingV1beta1BigQuerySourceResponse,
            Map<String, dynamic>
          >(bigquerySource, (value) => value.toMap()),
      'classificationMetadata':
          pulumi.Input.mapInputValue<
            GoogleCloudDatalabelingV1beta1ClassificationMetadataResponse,
            Map<String, dynamic>
          >(classificationMetadata, (value) => value.toMap()),
      'dataType': dataType,
      'gcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudDatalabelingV1beta1GcsSourceResponse,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
      'textMetadata':
          pulumi.Input.mapInputValue<
            GoogleCloudDatalabelingV1beta1TextMetadataResponse,
            Map<String, dynamic>
          >(textMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationType: pulumi.decodeInput(
        map['annotationType'],
        pulumi.decodeString,
      ),
      bigquerySource: pulumi.decodeObjectInput(
        map['bigquerySource'],
        GoogleCloudDatalabelingV1beta1BigQuerySourceResponse.fromMap,
      ),
      classificationMetadata: pulumi.decodeObjectInput(
        map['classificationMetadata'],
        GoogleCloudDatalabelingV1beta1ClassificationMetadataResponse.fromMap,
      ),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GoogleCloudDatalabelingV1beta1GcsSourceResponse.fromMap,
      ),
      textMetadata: pulumi.decodeObjectInput(
        map['textMetadata'],
        GoogleCloudDatalabelingV1beta1TextMetadataResponse.fromMap,
      ),
    );
  }
}
