// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Details of the recovery orchestration plan operation execution.
class const RecoveryPlanOperationStatusResponse({
  /// Error details for the most recent execution of the recovery orchestration plan.
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// The most recent execution time of the recovery orchestration plan in UTC.
  required final pulumi.Input<String> lastExecutedAt,

  /// The status of the most recent execution of the recovery orchestration plan.
  required final pulumi.Input<String> operationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'lastExecutedAt': lastExecutedAt,
      'operationStatus': operationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      lastExecutedAt: pulumi.decodeInput(
        map['lastExecutedAt'],
        pulumi.decodeString,
      ),
      operationStatus: pulumi.decodeInput(
        map['operationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
