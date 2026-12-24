// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_validation_report_response.dart';
import 'import_error_response.dart';

/// A resource that aggregates errors across import job files.
class const ValidationReportResponse({
  /// List of errors found in files.
  required final pulumi.Input<List<FileValidationReportResponse>>
  fileValidations,

  /// List of job level errors.
  required final pulumi.Input<List<ImportErrorResponse>> jobErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileValidations':
          pulumi.Input.mapInputValue<
            List<FileValidationReportResponse>,
            List<Map<String, dynamic>>
          >(
            fileValidations,
            (value) =>
                pulumi.Input.encodeList<
                  FileValidationReportResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jobErrors':
          pulumi.Input.mapInputValue<
            List<ImportErrorResponse>,
            List<Map<String, dynamic>>
          >(
            jobErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileValidations: pulumi.decodeInput(
        map['fileValidations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileValidationReportResponse.fromMap,
        ),
      ),
      jobErrors: pulumi.decodeInput(
        map['jobErrors'],
        (value) => pulumi.decodeObjectList(value, ImportErrorResponse.fromMap),
      ),
    );
  }
}
