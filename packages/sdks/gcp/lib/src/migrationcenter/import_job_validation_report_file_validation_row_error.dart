// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_validation_report_file_validation_row_error_archive_error.dart';
import 'import_job_validation_report_file_validation_row_error_csv_error.dart';
import 'import_job_validation_report_file_validation_row_error_error.dart';
import 'import_job_validation_report_file_validation_row_error_xlsx_error.dart';

class const ImportJobValidationReportFileValidationRowError({
  /// (Output)
  /// Error details for an archive file.
  /// Structure is documented below.
  final pulumi.Input<
    List<ImportJobValidationReportFileValidationRowErrorArchiveError>?
  >?
  archiveErrors,

  /// (Output)
  /// The asset title.
  final pulumi.Input<String?>? assetTitle,

  /// (Output)
  /// Error details for a CSV file.
  /// Structure is documented below.
  final pulumi.Input<
    List<ImportJobValidationReportFileValidationRowErrorCsvError>?
  >?
  csvErrors,

  /// (Output)
  /// The list of errors detected in the row.
  /// Structure is documented below.
  final pulumi.Input<
    List<ImportJobValidationReportFileValidationRowErrorError>?
  >?
  errors,

  /// (Output)
  /// The row number where the error was detected.
  final pulumi.Input<int?>? rowNumber,

  /// (Output)
  /// The name of the VM in the row.
  final pulumi.Input<String?>? vmName,

  /// (Output)
  /// The VM UUID.
  final pulumi.Input<String?>? vmUuid,

  /// (Output)
  /// Error details for an XLSX file.
  /// Structure is documented below.
  final pulumi.Input<
    List<ImportJobValidationReportFileValidationRowErrorXlsxError>?
  >?
  xlsxErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidationRowErrorArchiveError>,
            List<Map<String, dynamic>>
          >(
            archiveErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidationRowErrorArchiveError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assetTitle': ?assetTitle,
      'csvErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidationRowErrorCsvError>,
            List<Map<String, dynamic>>
          >(
            csvErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidationRowErrorCsvError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidationRowErrorError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidationRowErrorError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowNumber': ?rowNumber,
      'vmName': ?vmName,
      'vmUuid': ?vmUuid,
      'xlsxErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidationRowErrorXlsxError>,
            List<Map<String, dynamic>>
          >(
            xlsxErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidationRowErrorXlsxError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveErrors: pulumi.decodeOptionalInput(
        map['archiveErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportFileValidationRowErrorArchiveError.fromMap,
        ),
      ),
      assetTitle: pulumi.decodeOptionalInput(
        map['assetTitle'],
        pulumi.decodeString,
      ),
      csvErrors: pulumi.decodeOptionalInput(
        map['csvErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportFileValidationRowErrorCsvError.fromMap,
        ),
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportFileValidationRowErrorError.fromMap,
        ),
      ),
      rowNumber: pulumi.decodeOptionalInput(map['rowNumber'], pulumi.decodeInt),
      vmName: pulumi.decodeOptionalInput(map['vmName'], pulumi.decodeString),
      vmUuid: pulumi.decodeOptionalInput(map['vmUuid'], pulumi.decodeString),
      xlsxErrors: pulumi.decodeOptionalInput(
        map['xlsxErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportFileValidationRowErrorXlsxError.fromMap,
        ),
      ),
    );
  }
}
