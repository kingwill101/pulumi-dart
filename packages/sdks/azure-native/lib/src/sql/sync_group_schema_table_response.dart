// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sync_group_schema_table_column_response.dart';

/// Properties of table in sync group schema.
class const SyncGroupSchemaTableResponse({
  /// List of columns in sync group schema.
  final pulumi.Input<List<SyncGroupSchemaTableColumnResponse>?>? columns,

  /// Quoted name of sync group schema table.
  final pulumi.Input<String?>? quotedName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<SyncGroupSchemaTableColumnResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  SyncGroupSchemaTableColumnResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          SyncGroupSchemaTableColumnResponse.fromMap,
        ),
      ),
      quotedName: pulumi.decodeOptionalInput(
        map['quotedName'],
        pulumi.decodeString,
      ),
    );
  }
}
