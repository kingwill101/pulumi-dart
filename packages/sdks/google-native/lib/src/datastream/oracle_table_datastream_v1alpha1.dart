// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_column_datastream_v1alpha1.dart';

/// Oracle table.
class const OracleTableDatastreamV1alpha1({
  /// Oracle columns in the schema. When unspecified as part of inclue/exclude lists, includes/excludes everything.
  final pulumi.Input<List<OracleColumnDatastreamV1alpha1>?>? oracleColumns,

  /// Table name.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<OracleColumnDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            oracleColumns,
            (value) =>
                pulumi.Input.encodeList<
                  OracleColumnDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleColumns: pulumi.decodeOptionalInput(
        map['oracleColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          OracleColumnDatastreamV1alpha1.fromMap,
        ),
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
