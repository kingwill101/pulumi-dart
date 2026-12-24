// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_validation_report_file_validation_file_error.dart';
import 'import_job_validation_report_file_validation_row_error.dart';

class const ImportJobValidationReportFileValidation({
  /// (Output)
  /// List of file level errors.
  /// Structure is documented below.
  final pulumi.Input<List<ImportJobValidationReportFileValidationFileError>?>?
  fileErrors,

  /// (Output)
  /// The name of the file.
  final pulumi.Input<String?>? fileName,

  /// (Output)
  /// Flag indicating that processing was aborted due to maximum number of
  /// errors.
  final pulumi.Input<bool?>? partialReport,

  /// (Output)
  /// Partial list of rows that encountered validation error.
  /// Structure is documented below.
  final pulumi.Input<List<ImportJobValidationReportFileValidationRowError>?>?
  rowErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidationFileError>,
            List<Map<String, dynamic>>
          >(
            fileErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidationFileError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileName': ?fileName,
      'partialReport': ?partialReport,
      'rowErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidationRowError>,
            List<Map<String, dynamic>>
          >(
            rowErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidationRowError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileErrors: pulumi.decodeOptionalInput(
        map['fileErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportFileValidationFileError.fromMap,
        ),
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      partialReport: pulumi.decodeOptionalInput(
        map['partialReport'],
        pulumi.decodeBool,
      ),
      rowErrors: pulumi.decodeOptionalInput(
        map['rowErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportFileValidationRowError.fromMap,
        ),
      ),
    );
  }
}
