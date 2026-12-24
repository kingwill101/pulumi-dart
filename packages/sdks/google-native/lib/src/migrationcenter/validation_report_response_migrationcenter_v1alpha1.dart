// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_validation_report_response_migrationcenter_v1alpha1.dart';
import 'import_error_response_migrationcenter_v1alpha1.dart';

/// A resource that aggregates errors across import job files.
class const ValidationReportResponseMigrationcenterV1alpha1({
  /// List of errors found in files.
  required final pulumi.Input<
    List<FileValidationReportResponseMigrationcenterV1alpha1>
  >
  fileValidations,

  /// List of job level errors.
  required final pulumi.Input<List<ImportErrorResponseMigrationcenterV1alpha1>>
  jobErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileValidations':
          pulumi.Input.mapInputValue<
            List<FileValidationReportResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            fileValidations,
            (value) =>
                pulumi.Input.encodeList<
                  FileValidationReportResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileValidations: pulumi.decodeInput(
        map['fileValidations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileValidationReportResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
      jobErrors: pulumi.decodeInput(
        map['jobErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportErrorResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
    );
  }
}
