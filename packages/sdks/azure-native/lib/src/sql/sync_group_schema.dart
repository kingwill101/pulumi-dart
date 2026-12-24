// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sync_group_schema_table.dart';

/// Properties of sync group schema.
class const SyncGroupSchema({
  /// Name of master sync member where the schema is from.
  final pulumi.Input<String?>? masterSyncMemberName,

  /// List of tables in sync group schema.
  final pulumi.Input<List<SyncGroupSchemaTable>?>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'masterSyncMemberName': ?masterSyncMemberName,
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<SyncGroupSchemaTable>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  SyncGroupSchemaTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      masterSyncMemberName: pulumi.decodeOptionalInput(
        map['masterSyncMemberName'],
        pulumi.decodeString,
      ),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(value, SyncGroupSchemaTable.fromMap),
      ),
    );
  }
}
