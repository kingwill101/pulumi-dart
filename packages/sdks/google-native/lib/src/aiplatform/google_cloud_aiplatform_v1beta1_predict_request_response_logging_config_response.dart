// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_destination_response.dart';

/// Configuration for logging request-response to a BigQuery table.
class const GoogleCloudAiplatformV1beta1PredictRequestResponseLoggingConfigResponse({
  /// BigQuery table for logging. If only given a project, a new dataset will be created with name `logging__` where will be made BigQuery-dataset-name compatible (e.g. most special characters will become underscores). If no table name is given, a new table will be created with name `request_response_logging`
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1BigQueryDestinationResponse
  >
  bigqueryDestination,

  /// If logging is enabled or not.
  required final pulumi.Input<bool> enabled,

  /// Percentage of requests to be logged, expressed as a fraction in range(0,1].
  required final pulumi.Input<double> samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1BigQueryDestinationResponse,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'enabled': enabled,
      'samplingRate': samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeObjectInput(
        map['bigqueryDestination'],
        GoogleCloudAiplatformV1beta1BigQueryDestinationResponse.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      samplingRate: pulumi.decodeInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
