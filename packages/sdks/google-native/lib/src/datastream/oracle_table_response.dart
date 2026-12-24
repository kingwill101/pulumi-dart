// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_column_response.dart';

/// Oracle table.
class const OracleTableResponse({
  /// Oracle columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  required final pulumi.Input<List<OracleColumnResponse>> oracleColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleColumns':
          pulumi.Input.mapInputValue<
            List<OracleColumnResponse>,
            List<Map<String, dynamic>>
          >(
            oracleColumns,
            (value) =>
                pulumi.Input.encodeList<
                  OracleColumnResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleColumns: pulumi.decodeInput(
        map['oracleColumns'],
        (value) => pulumi.decodeObjectList(value, OracleColumnResponse.fromMap),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
