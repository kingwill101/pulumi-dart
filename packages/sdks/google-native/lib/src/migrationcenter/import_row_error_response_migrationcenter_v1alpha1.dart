// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_error_response_migrationcenter_v1alpha1.dart';

/// A resource that reports the import job errors at row level.
class const ImportRowErrorResponseMigrationcenterV1alpha1({
  /// The list of errors detected in the row.
  required final pulumi.Input<List<ImportErrorResponseMigrationcenterV1alpha1>>
  errors,

  /// The row number where the error was detected.
  required final pulumi.Input<int> rowNumber,

  /// The name of the VM in the row.
  required final pulumi.Input<String> vmName,

  /// The VM UUID.
  required final pulumi.Input<String> vmUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<ImportErrorResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportErrorResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowNumber': rowNumber,
      'vmName': vmName,
      'vmUuid': vmUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportErrorResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
      rowNumber: pulumi.decodeInput(map['rowNumber'], pulumi.decodeInt),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
      vmUuid: pulumi.decodeInput(map['vmUuid'], pulumi.decodeString),
    );
  }
}
