// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_column_datastream_v1alpha1.dart';

/// MySQL table.
class const MysqlTableDatastreamV1alpha1({
  /// MySQL columns in the database. When unspecified as part of include/exclude lists, includes/excludes everything.
  final pulumi.Input<List<MysqlColumnDatastreamV1alpha1>?>? mysqlColumns,

  /// Table name.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<MysqlColumnDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            mysqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlColumnDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlColumns: pulumi.decodeOptionalInput(
        map['mysqlColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          MysqlColumnDatastreamV1alpha1.fromMap,
        ),
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
