// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sync_group_schema_table_column.dart';

/// Properties of table in sync group schema.
class const SyncGroupSchemaTable({
  /// List of columns in sync group schema.
  final pulumi.Input<List<SyncGroupSchemaTableColumn>?>? columns,

  /// Quoted name of sync group schema table.
  final pulumi.Input<String?>? quotedName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<SyncGroupSchemaTableColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  SyncGroupSchemaTableColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quotedName': ?quotedName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) =>
            pulumi.decodeObjectList(value, SyncGroupSchemaTableColumn.fromMap),
      ),
      quotedName: pulumi.decodeOptionalInput(
        map['quotedName'],
        pulumi.decodeString,
      ),
    );
  }
}
