// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_source_response.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_source_response.dart';

/// Configures the input to BatchPredictionJob. See Model.supported_input_storage_formats for Model's supported input formats, and how instances should be expressed via any of them.
class const GoogleCloudAiplatformV1beta1BatchPredictionJobInputConfigResponse({
  /// The BigQuery location of the input table. The schema of the table should be in the format described by the given context OpenAPI Schema, if one is provided. The table may contain additional columns that are not described by the schema, and they will be ignored.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1BigQuerySourceResponse
  >
  bigquerySource,

  /// The Cloud Storage location for the input instances.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1GcsSourceResponse>
  gcsSource,

  /// The format in which instances are given, must be one of the Model's supported_input_storage_formats.
  required final pulumi.Input<String> instancesFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigquerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1BigQuerySourceResponse,
            Map<String, dynamic>
          >(bigquerySource, (value) => value.toMap()),
      'gcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsSourceResponse,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
      'instancesFormat': instancesFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigquerySource: pulumi.decodeObjectInput(
        map['bigquerySource'],
        GoogleCloudAiplatformV1beta1BigQuerySourceResponse.fromMap,
      ),
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GoogleCloudAiplatformV1beta1GcsSourceResponse.fromMap,
      ),
      instancesFormat: pulumi.decodeInput(
        map['instancesFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
