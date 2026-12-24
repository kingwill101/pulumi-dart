// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_reference_response.dart';

class const SnapshotDefinitionResponse({
  /// [Required] Reference describing the ID of the table that was snapshot.
  required final pulumi.Input<TableReferenceResponse> baseTableReference,

  /// [Required] The time at which the base table was snapshot. This value is reported in the JSON response using RFC3339 format.
  required final pulumi.Input<String> snapshotTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseTableReference':
          pulumi.Input.mapInputValue<
            TableReferenceResponse,
            Map<String, dynamic>
          >(baseTableReference, (value) => value.toMap()),
      'snapshotTime': snapshotTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseTableReference: pulumi.decodeObjectInput(
        map['baseTableReference'],
        TableReferenceResponse.fromMap,
      ),
      snapshotTime: pulumi.decodeInput(
        map['snapshotTime'],
        pulumi.decodeString,
      ),
    );
  }
}
