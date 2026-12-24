// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_error_response_migrationcenter_v1alpha1.dart';
import 'validation_report_response_migrationcenter_v1alpha1.dart';

/// A resource that reports result of the import job execution.
class const ExecutionReportResponseMigrationcenterV1alpha1({
  /// Validation errors encountered during the execution of the import job.
  required final pulumi.Input<ValidationReportResponseMigrationcenterV1alpha1>
  executionErrors,

  /// Total number of asset frames reported for the import job.
  required final pulumi.Input<int> framesReported,

  /// List of job-level errors. Deprecated, use the job errors under execution_errors instead.
  required final pulumi.Input<List<ImportErrorResponseMigrationcenterV1alpha1>>
  jobErrors,

  /// Total number of rows in the import job.
  required final pulumi.Input<int> totalRowsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionErrors':
          pulumi.Input.mapInputValue<
            ValidationReportResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(executionErrors, (value) => value.toMap()),
      'framesReported': framesReported,
      'jobErrors':
          pulumi.Input.mapInputValue<
            List<ImportErrorResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            jobErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportErrorResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalRowsCount': totalRowsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionErrors: pulumi.decodeObjectInput(
        map['executionErrors'],
        ValidationReportResponseMigrationcenterV1alpha1.fromMap,
      ),
      framesReported: pulumi.decodeInput(
        map['framesReported'],
        pulumi.decodeInt,
      ),
      jobErrors: pulumi.decodeInput(
        map['jobErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportErrorResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
      totalRowsCount: pulumi.decodeInput(
        map['totalRowsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
