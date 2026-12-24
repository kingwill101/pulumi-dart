// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_execution_report_execution_error_file_validation.dart';
import 'import_job_execution_report_execution_error_job_error.dart';

class const ImportJobExecutionReportExecutionError({
  /// (Output)
  /// List of errors found in files.
  /// Structure is documented below.
  final pulumi.Input<
    List<ImportJobExecutionReportExecutionErrorFileValidation>?
  >?
  fileValidations,

  /// (Output)
  /// List of job level errors.
  /// Structure is documented below.
  final pulumi.Input<List<ImportJobExecutionReportExecutionErrorJobError>?>?
  jobErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileValidations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobExecutionReportExecutionErrorFileValidation>,
            List<Map<String, dynamic>>
          >(
            fileValidations,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobExecutionReportExecutionErrorFileValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jobErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobExecutionReportExecutionErrorJobError>,
            List<Map<String, dynamic>>
          >(
            jobErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobExecutionReportExecutionErrorJobError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileValidations: pulumi.decodeOptionalInput(
        map['fileValidations'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobExecutionReportExecutionErrorFileValidation.fromMap,
        ),
      ),
      jobErrors: pulumi.decodeOptionalInput(
        map['jobErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobExecutionReportExecutionErrorJobError.fromMap,
        ),
      ),
    );
  }
}
