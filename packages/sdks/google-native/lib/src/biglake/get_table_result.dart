// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_table_options_response.dart';

/// Result data returned by getTable.
class const GetTableResult({
  /// The creation time of the table.
  final String? createTime,

  /// The deletion time of the table. Only set after the table is deleted.
  final String? deleteTime,

  /// The checksum of a table object computed by the server based on the value of other fields. It may be sent on update requests to ensure the client has an up-to-date value before proceeding. It is only checked for update table operations.
  final String? etag,

  /// The time when this table is considered expired. Only set after the table is deleted.
  final String? expireTime,

  /// Options of a Hive table.
  final HiveTableOptionsResponse? hiveOptions,

  /// The resource name. Format: projects/{project_id_or_number}/locations/{location_id}/catalogs/{catalog_id}/databases/{database_id}/tables/{table_id}
  final String? name,

  /// The table type.
  final String? type,

  /// The last modification time of the table.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'hiveOptions': ?hiveOptions?.toMap(),
      'name': ?name,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      hiveOptions: pulumi.decodeNullableObject(
        map['hiveOptions'],
        HiveTableOptionsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
