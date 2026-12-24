// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_predict_request_response_logging_config_bigquery_destination.dart';

class const AiEndpointPredictRequestResponseLoggingConfig({
  /// BigQuery table for logging. If only given a project, a new dataset will be created with name `logging_&lt;endpoint-display-name&gt;_&lt;endpoint-id&gt;` where will be made BigQuery-dataset-name compatible (e.g. most special characters will become underscores). If no table name is given, a new table will be created with name `requestResponseLogging`
  /// Structure is documented below.
  final pulumi.Input<
    AiEndpointPredictRequestResponseLoggingConfigBigqueryDestination?
  >?
  bigqueryDestination,

  /// If logging is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// Percentage of requests to be logged, expressed as a fraction in range(0,1]
  final pulumi.Input<double?>? samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointPredictRequestResponseLoggingConfigBigqueryDestination,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'enabled': ?enabled,
      'samplingRate': ?samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeOptionalObjectInput(
        map['bigqueryDestination'],
        AiEndpointPredictRequestResponseLoggingConfigBigqueryDestination
            .fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      samplingRate: pulumi.decodeOptionalInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
