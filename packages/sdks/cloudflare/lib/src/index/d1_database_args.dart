// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'd1_database_read_replication.dart';

/// {@template pulumi_index_d1_database_d1_database_args_doc}
/// The set of arguments for D1Database.
/// {@endtemplate}
/// {@macro pulumi_index_d1_database_d1_database_args_doc}
class const D1DatabaseArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Comma-separated list of fields to include in the response. When omitted,
  /// all fields are returned.
  final pulumi.Input<List<String>?>? fields,

  /// Specify the location to restrict the D1 database to run and store data. If this option is present, the location hint is ignored.
  /// Available values: "eu", "fedramp", "us".
  final pulumi.Input<String?>? jurisdiction,

  /// D1 database name.
  required final pulumi.Input<String> name,

  /// Specify the region to create the D1 primary, if available. If this option is omitted, the D1 will be created as close as possible to the current user.
  /// Available values: "wnam", "enam", "weur", "eeur", "apac", "oc".
  final pulumi.Input<String?>? primaryLocationHint,

  /// Configuration for D1 read replication.
  final pulumi.Input<D1DatabaseReadReplication?>? readReplication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'fields': ?fields,
      'jurisdiction': ?jurisdiction,
      'name': name,
      'primaryLocationHint': ?primaryLocationHint,
      'readReplication':
          ?pulumi.Input.mapOptionalInputValue<
            D1DatabaseReadReplication,
            Map<String, dynamic>
          >(readReplication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primaryLocationHint: pulumi.decodeOptionalInput(
        map['primaryLocationHint'],
        pulumi.decodeString,
      ),
      readReplication: pulumi.decodeOptionalObjectInput(
        map['readReplication'],
        D1DatabaseReadReplication.fromMap,
      ),
    );
  }
}
