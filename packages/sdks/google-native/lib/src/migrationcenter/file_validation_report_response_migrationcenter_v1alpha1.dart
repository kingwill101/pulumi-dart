// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_error_response_migrationcenter_v1alpha1.dart';
import 'import_row_error_response_migrationcenter_v1alpha1.dart';

/// A resource that aggregates the validation errors found in an import job file.
class const FileValidationReportResponseMigrationcenterV1alpha1({
  /// List of file level errors.
  required final pulumi.Input<List<ImportErrorResponseMigrationcenterV1alpha1>>
  fileErrors,

  /// The name of the file.
  required final pulumi.Input<String> fileName,

  /// Flag indicating that processing was aborted due to maximum number of errors.
  required final pulumi.Input<bool> partialReport,

  /// Partial list of rows that encountered validation error.
  required final pulumi.Input<
    List<ImportRowErrorResponseMigrationcenterV1alpha1>
  >
  rowErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileErrors':
          pulumi.Input.mapInputValue<
            List<ImportErrorResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            fileErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportErrorResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileName': fileName,
      'partialReport': partialReport,
      'rowErrors':
          pulumi.Input.mapInputValue<
            List<ImportRowErrorResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            rowErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportRowErrorResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileErrors: pulumi.decodeInput(
        map['fileErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportErrorResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      partialReport: pulumi.decodeInput(
        map['partialReport'],
        pulumi.decodeBool,
      ),
      rowErrors: pulumi.decodeInput(
        map['rowErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportRowErrorResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
    );
  }
}
