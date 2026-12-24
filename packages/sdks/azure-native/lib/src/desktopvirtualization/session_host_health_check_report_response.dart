// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_host_health_check_failure_details_response.dart';

/// The report for session host information.
class const SessionHostHealthCheckReportResponse({
  /// Additional detailed information on the failure.
  required final pulumi.Input<SessionHostHealthCheckFailureDetailsResponse>
  additionalFailureDetails,

  /// Represents the name of the health check operation performed.
  required final pulumi.Input<String> healthCheckName,

  /// Represents the Health state of the health check we performed.
  required final pulumi.Input<String> healthCheckResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFailureDetails':
          pulumi.Input.mapInputValue<
            SessionHostHealthCheckFailureDetailsResponse,
            Map<String, dynamic>
          >(additionalFailureDetails, (value) => value.toMap()),
      'healthCheckName': healthCheckName,
      'healthCheckResult': healthCheckResult,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFailureDetails: pulumi.decodeObjectInput(
        map['additionalFailureDetails'],
        SessionHostHealthCheckFailureDetailsResponse.fromMap,
      ),
      healthCheckName: pulumi.decodeInput(
        map['healthCheckName'],
        pulumi.decodeString,
      ),
      healthCheckResult: pulumi.decodeInput(
        map['healthCheckResult'],
        pulumi.decodeString,
      ),
    );
  }
}
