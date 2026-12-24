// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures various aspects of Dataform code compilation.
class const CodeCompilationConfigResponse({
  /// Optional. The default schema (BigQuery dataset ID) for assertions.
  required final pulumi.Input<String> assertionSchema,

  /// Optional. The suffix that should be appended to all database (Google Cloud project ID) names.
  required final pulumi.Input<String> databaseSuffix,

  /// Optional. The default database (Google Cloud project ID).
  required final pulumi.Input<String> defaultDatabase,

  /// Optional. The default BigQuery location to use. Defaults to "US". See the BigQuery docs for a full list of locations: https://cloud.google.com/bigquery/docs/locations.
  required final pulumi.Input<String> defaultLocation,

  /// Optional. The default schema (BigQuery dataset ID).
  required final pulumi.Input<String> defaultSchema,

  /// Optional. The suffix that should be appended to all schema (BigQuery dataset ID) names.
  required final pulumi.Input<String> schemaSuffix,

  /// Optional. The prefix that should be prepended to all table names.
  required final pulumi.Input<String> tablePrefix,

  /// Optional. User-defined variables that are made available to project code during compilation.
  required final pulumi.Input<Map<String, String>> vars,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionSchema': assertionSchema,
      'databaseSuffix': databaseSuffix,
      'defaultDatabase': defaultDatabase,
      'defaultLocation': defaultLocation,
      'defaultSchema': defaultSchema,
      'schemaSuffix': schemaSuffix,
      'tablePrefix': tablePrefix,
      'vars': vars,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionSchema: pulumi.decodeInput(
        map['assertionSchema'],
        pulumi.decodeString,
      ),
      databaseSuffix: pulumi.decodeInput(
        map['databaseSuffix'],
        pulumi.decodeString,
      ),
      defaultDatabase: pulumi.decodeInput(
        map['defaultDatabase'],
        pulumi.decodeString,
      ),
      defaultLocation: pulumi.decodeInput(
        map['defaultLocation'],
        pulumi.decodeString,
      ),
      defaultSchema: pulumi.decodeInput(
        map['defaultSchema'],
        pulumi.decodeString,
      ),
      schemaSuffix: pulumi.decodeInput(
        map['schemaSuffix'],
        pulumi.decodeString,
      ),
      tablePrefix: pulumi.decodeInput(map['tablePrefix'], pulumi.decodeString),
      vars: pulumi.decodeInput(
        map['vars'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
