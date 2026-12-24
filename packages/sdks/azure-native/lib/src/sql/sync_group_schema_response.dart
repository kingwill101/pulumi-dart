// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sync_group_schema_table_response.dart';

/// Properties of sync group schema.
class const SyncGroupSchemaResponse({
  /// Name of master sync member where the schema is from.
  final pulumi.Input<String?>? masterSyncMemberName,

  /// List of tables in sync group schema.
  final pulumi.Input<List<SyncGroupSchemaTableResponse>?>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'masterSyncMemberName': ?masterSyncMemberName,
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<SyncGroupSchemaTableResponse>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  SyncGroupSchemaTableResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          SyncGroupSchemaTableResponse.fromMap,
        ),
      ),
    );
  }
}
