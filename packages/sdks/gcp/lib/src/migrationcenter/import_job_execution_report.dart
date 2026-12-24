// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_execution_report_execution_error.dart';

class const ImportJobExecutionReport({
  /// (Output)
  /// A resource that aggregates errors across import job files.
  /// Structure is documented below.
  final pulumi.Input<List<ImportJobExecutionReportExecutionError>?>?
  executionErrors,

  /// (Output)
  /// Total number of asset frames reported for the import job.
  final pulumi.Input<int?>? framesReported,

  /// (Output)
  /// Total number of rows in the import job.
  final pulumi.Input<int?>? totalRowsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobExecutionReportExecutionError>,
            List<Map<String, dynamic>>
          >(
            executionErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobExecutionReportExecutionError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'framesReported': ?framesReported,
      'totalRowsCount': ?totalRowsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionErrors: pulumi.decodeOptionalInput(
        map['executionErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobExecutionReportExecutionError.fromMap,
        ),
      ),
      framesReported: pulumi.decodeOptionalInput(
        map['framesReported'],
        pulumi.decodeInt,
      ),
      totalRowsCount: pulumi.decodeOptionalInput(
        map['totalRowsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
