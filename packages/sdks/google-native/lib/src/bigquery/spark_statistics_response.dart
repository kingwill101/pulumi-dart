// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_logging_info_response.dart';

class const SparkStatisticsResponse({
  /// Endpoints generated for the Spark job.
  required final pulumi.Input<Map<String, String>> endpoints,

  /// Logging info is used to generate a link to Cloud Logging.
  required final pulumi.Input<SparkLoggingInfoResponse> loggingInfo,

  /// Spark job id if a Spark job is created successfully.
  required final pulumi.Input<String> sparkJobId,

  /// Location where the Spark job is executed.
  required final pulumi.Input<String> sparkJobLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints': endpoints,
      'loggingInfo':
          pulumi.Input.mapInputValue<
            SparkLoggingInfoResponse,
            Map<String, dynamic>
          >(loggingInfo, (value) => value.toMap()),
      'sparkJobId': sparkJobId,
      'sparkJobLocation': sparkJobLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loggingInfo: pulumi.decodeObjectInput(
        map['loggingInfo'],
        SparkLoggingInfoResponse.fromMap,
      ),
      sparkJobId: pulumi.decodeInput(map['sparkJobId'], pulumi.decodeString),
      sparkJobLocation: pulumi.decodeInput(
        map['sparkJobLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
