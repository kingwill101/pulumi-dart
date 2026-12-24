// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_execution_report_execution_error_file_validation_row_error_archive_error_csv_error.dart';

class const ImportJobExecutionReportExecutionErrorFileValidationRowErrorArchiveError({
  /// (Output)
  /// Error details for a CSV file.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ImportJobExecutionReportExecutionErrorFileValidationRowErrorArchiveErrorCsvError
    >?
  >?
  csvErrors,

  /// (Output)
  /// The file path inside the archive where the error was detected.
  final pulumi.Input<String?>? filePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ImportJobExecutionReportExecutionErrorFileValidationRowErrorArchiveErrorCsvError
            >,
            List<Map<String, dynamic>>
          >(
            csvErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobExecutionReportExecutionErrorFileValidationRowErrorArchiveErrorCsvError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filePath': ?filePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvErrors: pulumi.decodeOptionalInput(
        map['csvErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobExecutionReportExecutionErrorFileValidationRowErrorArchiveErrorCsvError
              .fromMap,
        ),
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
    );
  }
}
