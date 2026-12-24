// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_report_response.dart';

/// A resource that reports result of the import job execution.
class const ExecutionReportResponse({
  /// Validation errors encountered during the execution of the import job.
  required final pulumi.Input<ValidationReportResponse> executionErrors,

  /// Total number of asset frames reported for the import job.
  required final pulumi.Input<int> framesReported,

  /// Total number of rows in the import job.
  required final pulumi.Input<int> totalRowsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionErrors':
          pulumi.Input.mapInputValue<
            ValidationReportResponse,
            Map<String, dynamic>
          >(executionErrors, (value) => value.toMap()),
      'framesReported': framesReported,
      'totalRowsCount': totalRowsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionErrors: pulumi.decodeObjectInput(
        map['executionErrors'],
        ValidationReportResponse.fromMap,
      ),
      framesReported: pulumi.decodeInput(
        map['framesReported'],
        pulumi.decodeInt,
      ),
      totalRowsCount: pulumi.decodeInput(
        map['totalRowsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
