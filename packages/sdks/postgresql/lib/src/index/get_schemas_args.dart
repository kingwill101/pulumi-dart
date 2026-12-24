// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_schemas_get_schemas_args_doc}
/// Arguments for getSchemas.
/// {@endtemplate}
/// {@macro pulumi_index_get_schemas_get_schemas_args_doc}
class const GetSchemasArgs({
  /// The PostgreSQL database which will be queried for schema names.
  required final pulumi.Input<String> database,

  /// Determines whether to include system schemas (pg_ prefix and information_schema). 'public' will always be included. Defaults to ``false``.
  final pulumi.Input<bool?>? includeSystemSchemas,

  /// List of expressions which will be pattern matched in the query using the PostgreSQL ``LIKE ALL`` operators.
  final pulumi.Input<List<String>?>? likeAllPatterns,

  /// List of expressions which will be pattern matched in the query using the PostgreSQL ``LIKE ANY`` operators.
  final pulumi.Input<List<String>?>? likeAnyPatterns,

  /// List of expressions which will be pattern matched in the query using the PostgreSQL ``NOT LIKE ALL`` operators.
  final pulumi.Input<List<String>?>? notLikeAllPatterns,

  /// Expression which will be pattern matched in the query using the PostgreSQL ``~`` (regular expression match) operator.
  ///
  /// Note that all optional arguments can be used in conjunction.
  final pulumi.Input<String?>? regexPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'includeSystemSchemas': ?includeSystemSchemas,
      'likeAllPatterns': ?likeAllPatterns,
      'likeAnyPatterns': ?likeAnyPatterns,
      'notLikeAllPatterns': ?notLikeAllPatterns,
      'regexPattern': ?regexPattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      includeSystemSchemas: pulumi.decodeOptionalInput(
        map['includeSystemSchemas'],
        pulumi.decodeBool,
      ),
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
    );
  }
}
