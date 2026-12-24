// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSchemas.
class const GetSchemasResult({
  final String? database,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeSystemSchemas,
  final List<String>? likeAllPatterns,
  final List<String>? likeAnyPatterns,
  final List<String>? notLikeAllPatterns,
  final String? regexPattern,

  /// A list of full names of found schemas.
  final List<String>? schemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'id': ?id,
      'includeSystemSchemas': ?includeSystemSchemas,
      'likeAllPatterns': ?likeAllPatterns,
      'likeAnyPatterns': ?likeAnyPatterns,
      'notLikeAllPatterns': ?notLikeAllPatterns,
      'regexPattern': ?regexPattern,
      'schemas': ?schemas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptional(map['database'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeSystemSchemas: pulumi.decodeOptional(
        map['includeSystemSchemas'],
        pulumi.decodeBool,
      ),
      likeAllPatterns: pulumi.decodeOptional(
        map['likeAllPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      likeAnyPatterns: pulumi.decodeOptional(
        map['likeAnyPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notLikeAllPatterns: pulumi.decodeOptional(
        map['notLikeAllPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regexPattern: pulumi.decodeOptional(
        map['regexPattern'],
        pulumi.decodeString,
      ),
      schemas: pulumi.decodeOptional(
        map['schemas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
