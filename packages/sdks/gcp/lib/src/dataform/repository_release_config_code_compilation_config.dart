// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryReleaseConfigCodeCompilationConfig({
  /// Optional. The default schema (BigQuery dataset ID) for assertions.
  final pulumi.Input<String?>? assertionSchema,

  /// Optional. The suffix that should be appended to all database (Google Cloud project ID) names.
  final pulumi.Input<String?>? databaseSuffix,

  /// Optional. The default database (Google Cloud project ID).
  final pulumi.Input<String?>? defaultDatabase,

  /// Optional. The default BigQuery location to use. Defaults to "US".
  /// See the BigQuery docs for a full list of locations: https://cloud.google.com/bigquery/docs/locations.
  final pulumi.Input<String?>? defaultLocation,

  /// Optional. The default schema (BigQuery dataset ID).
  final pulumi.Input<String?>? defaultSchema,

  /// Optional. The suffix that should be appended to all schema (BigQuery dataset ID) names.
  final pulumi.Input<String?>? schemaSuffix,

  /// Optional. The prefix that should be prepended to all table names.
  final pulumi.Input<String?>? tablePrefix,

  /// Optional. User-defined variables that are made available to project code during compilation.
  /// An object containing a list of "key": value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? vars,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionSchema': ?assertionSchema,
      'databaseSuffix': ?databaseSuffix,
      'defaultDatabase': ?defaultDatabase,
      'defaultLocation': ?defaultLocation,
      'defaultSchema': ?defaultSchema,
      'schemaSuffix': ?schemaSuffix,
      'tablePrefix': ?tablePrefix,
      'vars': ?vars,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionSchema: pulumi.decodeOptionalInput(
        map['assertionSchema'],
        pulumi.decodeString,
      ),
      databaseSuffix: pulumi.decodeOptionalInput(
        map['databaseSuffix'],
        pulumi.decodeString,
      ),
      defaultDatabase: pulumi.decodeOptionalInput(
        map['defaultDatabase'],
        pulumi.decodeString,
      ),
      defaultLocation: pulumi.decodeOptionalInput(
        map['defaultLocation'],
        pulumi.decodeString,
      ),
      defaultSchema: pulumi.decodeOptionalInput(
        map['defaultSchema'],
        pulumi.decodeString,
      ),
      schemaSuffix: pulumi.decodeOptionalInput(
        map['schemaSuffix'],
        pulumi.decodeString,
      ),
      tablePrefix: pulumi.decodeOptionalInput(
        map['tablePrefix'],
        pulumi.decodeString,
      ),
      vars: pulumi.decodeOptionalInput(
        map['vars'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
