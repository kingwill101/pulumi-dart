// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_database_options_response.dart';

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  /// The creation time of the database.
  final String? createTime,

  /// The deletion time of the database. Only set after the database is deleted.
  final String? deleteTime,

  /// The time when this database is considered expired. Only set after the database is deleted.
  final String? expireTime,

  /// Options of a Hive database.
  final HiveDatabaseOptionsResponse? hiveOptions,

  /// The resource name. Format: projects/{project_id_or_number}/locations/{location_id}/catalogs/{catalog_id}/databases/{database_id}
  final String? name,

  /// The database type.
  final String? type,

  /// The last modification time of the database.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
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
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      hiveOptions: pulumi.decodeNullableObject(
        map['hiveOptions'],
        HiveDatabaseOptionsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
