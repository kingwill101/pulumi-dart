// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_column_response_datastream_v1alpha1.dart';

/// MySQL table.
class const MysqlTableResponseDatastreamV1alpha1({
  /// MySQL columns in the database. When unspecified as part of include/exclude lists, includes/excludes everything.
  required final pulumi.Input<List<MysqlColumnResponseDatastreamV1alpha1>>
  mysqlColumns,

  /// Table name.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlColumns':
          pulumi.Input.mapInputValue<
            List<MysqlColumnResponseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            mysqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlColumnResponseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlColumns: pulumi.decodeInput(
        map['mysqlColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          MysqlColumnResponseDatastreamV1alpha1.fromMap,
        ),
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
