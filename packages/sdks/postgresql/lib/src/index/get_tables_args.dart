// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_tables_get_tables_args_doc}
/// Arguments for getTables.
/// {@endtemplate}
/// {@macro pulumi_index_get_tables_get_tables_args_doc}
class const GetTablesArgs({
  /// The PostgreSQL database which will be queried for table names.
  required final pulumi.Input<String> database,

  /// List of expressions which will be pattern matched against table names in the query using the PostgreSQL ``LIKE ALL`` operators.
  final pulumi.Input<List<String>?>? likeAllPatterns,

  /// List of expressions which will be pattern matched against table names in the query using the PostgreSQL ``LIKE ANY`` operators.
  final pulumi.Input<List<String>?>? likeAnyPatterns,

  /// List of expressions which will be pattern matched against table names in the query using the PostgreSQL ``NOT LIKE ALL`` operators.
  final pulumi.Input<List<String>?>? notLikeAllPatterns,

  /// Expression which will be pattern matched against table names in the query using the PostgreSQL ``~`` (regular expression match) operator.
  ///
  /// Note that all optional arguments can be used in conjunction.
  final pulumi.Input<String?>? regexPattern,

  /// List of PostgreSQL schema(s) which will be queried for table names. Queries all schemas in the database by default.
  final pulumi.Input<List<String>?>? schemas,

  /// List of PostgreSQL table types which will be queried for table names. Includes all table types by default (including views and temp tables). Use 'BASE TABLE' for normal tables only.
  final pulumi.Input<List<String>?>? tableTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'likeAllPatterns': ?likeAllPatterns,
      'likeAnyPatterns': ?likeAnyPatterns,
      'notLikeAllPatterns': ?notLikeAllPatterns,
      'regexPattern': ?regexPattern,
      'schemas': ?schemas,
      'tableTypes': ?tableTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      likeAllPatterns: pulumi.decodeOptionalInput(
        map['likeAllPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      likeAnyPatterns: pulumi.decodeOptionalInput(
        map['likeAnyPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notLikeAllPatterns: pulumi.decodeOptionalInput(
        map['notLikeAllPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regexPattern: pulumi.decodeOptionalInput(
        map['regexPattern'],
        pulumi.decodeString,
      ),
      schemas: pulumi.decodeOptionalInput(
        map['schemas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tableTypes: pulumi.decodeOptionalInput(
        map['tableTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
