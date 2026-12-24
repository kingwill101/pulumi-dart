// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_table_options.dart';
import 'table_type.dart';

/// {@template pulumi_biglake_v1_table_args_doc}
/// The set of arguments for Table.
/// {@endtemplate}
/// {@macro pulumi_biglake_v1_table_args_doc}
class const TableArgs({
  required final pulumi.Input<String> catalogId,
  required final pulumi.Input<String> databaseId,

  /// The checksum of a table object computed by the server based on the value of other fields. It may be sent on update requests to ensure the client has an up-to-date value before proceeding. It is only checked for update table operations.
  final pulumi.Input<String?>? etag,

  /// Options of a Hive table.
  final pulumi.Input<HiveTableOptions?>? hiveOptions,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Required. The ID to use for the table, which will become the final component of the table's resource name.
  required final pulumi.Input<String> tableId,

  /// The table type.
  final pulumi.Input<TableType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'databaseId': databaseId,
      'etag': ?etag,
      'hiveOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HiveTableOptions,
            Map<String, dynamic>
          >(hiveOptions, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'tableId': tableId,
      'type': ?pulumi.Input.mapOptionalInputValue<TableType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      hiveOptions: pulumi.decodeOptionalObjectInput(
        map['hiveOptions'],
        HiveTableOptions.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(map['type'], TableType.fromValue),
    );
  }
}
