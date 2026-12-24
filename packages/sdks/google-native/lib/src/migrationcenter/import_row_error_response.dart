// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_error_response.dart';

/// A resource that reports the import job errors at row level.
class const ImportRowErrorResponse({
  /// The list of errors detected in the row.
  required final pulumi.Input<List<ImportErrorResponse>> errors,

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
            List<ImportErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ImportErrorResponse,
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
        (value) => pulumi.decodeObjectList(value, ImportErrorResponse.fromMap),
      ),
      rowNumber: pulumi.decodeInput(map['rowNumber'], pulumi.decodeInt),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
      vmUuid: pulumi.decodeInput(map['vmUuid'], pulumi.decodeString),
    );
  }
}
