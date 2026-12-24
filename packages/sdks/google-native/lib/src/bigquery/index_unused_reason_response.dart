// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_reference_response.dart';

class const IndexUnusedReasonResponse({
  /// Specifies the base table involved in the reason that no search index was used.
  required final pulumi.Input<TableReferenceResponse> baseTable,

  /// Specifies the high-level reason for the scenario when no search index was used.
  required final pulumi.Input<String> code,

  /// Specifies the name of the unused search index, if available.
  required final pulumi.Input<String> indexName,

  /// Free form human-readable reason for the scenario when no search index was used.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseTable':
          pulumi.Input.mapInputValue<
            TableReferenceResponse,
            Map<String, dynamic>
          >(baseTable, (value) => value.toMap()),
      'code': code,
      'indexName': indexName,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseTable: pulumi.decodeObjectInput(
        map['baseTable'],
        TableReferenceResponse.fromMap,
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
