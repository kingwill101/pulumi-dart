// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_validation_report_file_validation.dart';
import 'import_job_validation_report_job_error.dart';

class const ImportJobValidationReport({
  /// (Output)
  /// List of errors found in files.
  /// Structure is documented below.
  final pulumi.Input<List<ImportJobValidationReportFileValidation>?>?
  fileValidations,

  /// (Output)
  /// List of job level errors.
  /// Structure is documented below.
  final pulumi.Input<List<ImportJobValidationReportJobError>?>? jobErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileValidations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportFileValidation>,
            List<Map<String, dynamic>>
          >(
            fileValidations,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportFileValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jobErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportJobValidationReportJobError>,
            List<Map<String, dynamic>>
          >(
            jobErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportJobValidationReportJobError,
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
          ImportJobValidationReportFileValidation.fromMap,
        ),
      ),
      jobErrors: pulumi.decodeOptionalInput(
        map['jobErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportJobValidationReportJobError.fromMap,
        ),
      ),
    );
  }
}
