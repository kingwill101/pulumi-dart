// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'd1_database_read_replication.dart';

/// Input properties used for looking up and filtering D1Database resources.
class const D1DatabaseState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Specifies the timestamp the resource was created as an ISO8601 string.
  final pulumi.Input<String?>? createdAt,

  /// Comma-separated list of fields to include in the response. When omitted,
  /// all fields are returned.
  final pulumi.Input<List<String>?>? fields,

  /// The D1 database's size, in bytes.
  final pulumi.Input<double?>? fileSize,

  /// Specify the location to restrict the D1 database to run and store data. If this option is present, the location hint is ignored.
  /// Available values: "eu", "fedramp", "us".
  final pulumi.Input<String?>? jurisdiction,

  /// D1 database name.
  final pulumi.Input<String?>? name,

  /// The number of tables in the D1 database. This count is no longer accurate and should not be relied upon.
  final pulumi.Input<double?>? numTables,

  /// Specify the region to create the D1 primary, if available. If this option is omitted, the D1 will be created as close as possible to the current user.
  /// Available values: "wnam", "enam", "weur", "eeur", "apac", "oc".
  final pulumi.Input<String?>? primaryLocationHint,

  /// Configuration for D1 read replication.
  final pulumi.Input<D1DatabaseReadReplication?>? readReplication,

  /// D1 database identifier (UUID).
  final pulumi.Input<String?>? uuid,
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'fields': ?fields,
      'fileSize': ?fileSize,
      'jurisdiction': ?jurisdiction,
      'name': ?name,
      'numTables': ?numTables,
      'primaryLocationHint': ?primaryLocationHint,
      'readReplication':
          ?pulumi.Input.mapOptionalInputValue<
            D1DatabaseReadReplication,
            Map<String, dynamic>
          >(readReplication, (value) => value.toMap()),
      'uuid': ?uuid,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileSize: pulumi.decodeOptionalInput(
        map['fileSize'],
        pulumi.decodeNumber,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numTables: pulumi.decodeOptionalInput(
        map['numTables'],
        pulumi.decodeNumber,
      ),
      primaryLocationHint: pulumi.decodeOptionalInput(
        map['primaryLocationHint'],
        pulumi.decodeString,
      ),
      readReplication: pulumi.decodeOptionalObjectInput(
        map['readReplication'],
        D1DatabaseReadReplication.fromMap,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
