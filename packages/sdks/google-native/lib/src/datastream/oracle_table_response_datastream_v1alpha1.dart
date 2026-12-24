// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_column_response_datastream_v1alpha1.dart';

/// Oracle table.
class const OracleTableResponseDatastreamV1alpha1({
  /// Oracle columns in the schema. When unspecified as part of inclue/exclude lists, includes/excludes everything.
  required final pulumi.Input<List<OracleColumnResponseDatastreamV1alpha1>>
  oracleColumns,

  /// Table name.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleColumns':
          pulumi.Input.mapInputValue<
            List<OracleColumnResponseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            oracleColumns,
            (value) =>
                pulumi.Input.encodeList<
                  OracleColumnResponseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleColumns: pulumi.decodeInput(
        map['oracleColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          OracleColumnResponseDatastreamV1alpha1.fromMap,
        ),
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
