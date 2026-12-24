// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_d1_database_filter.dart';
import 'get_d1_database_read_replication.dart';

/// Result data returned by getD1Database.
class const GetD1DatabaseResult({
  /// Account identifier tag.
  final String? accountId,

  /// Specifies the timestamp the resource was created as an ISO8601 string.
  final String? createdAt,

  /// D1 database identifier (UUID).
  final String? databaseId,

  /// Comma-separated list of fields to include in the response. When omitted,
  /// all fields are returned.
  final List<String>? fields,

  /// The D1 database's size, in bytes.
  final double? fileSize,
  final GetD1DatabaseFilter? filter,

  /// D1 database identifier (UUID).
  final String? id,

  /// Specify the location to restrict the D1 database to run and store data. If this option is present, the location hint is ignored.
  /// Available values: "eu", "fedramp", "us".
  final String? jurisdiction,

  /// D1 database name.
  final String? name,

  /// The number of tables in the D1 database. This count is no longer accurate and should not be relied upon.
  final double? numTables,

  /// Configuration for D1 read replication.
  final GetD1DatabaseReadReplication? readReplication,

  /// D1 database identifier (UUID).
  final String? uuid,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'fields': ?fields,
      'fileSize': ?fileSize,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'jurisdiction': ?jurisdiction,
      'name': ?name,
      'numTables': ?numTables,
      'readReplication': ?readReplication?.toMap(),
      'uuid': ?uuid,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      databaseId: pulumi.decodeOptional(map['databaseId'], pulumi.decodeString),
      fields: pulumi.decodeOptional(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileSize: pulumi.decodeOptional(map['fileSize'], pulumi.decodeNumber),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetD1DatabaseFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptional(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numTables: pulumi.decodeOptional(map['numTables'], pulumi.decodeNumber),
      readReplication: pulumi.decodeNullableObject(
        map['readReplication'],
        GetD1DatabaseReadReplication.fromMap,
      ),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
