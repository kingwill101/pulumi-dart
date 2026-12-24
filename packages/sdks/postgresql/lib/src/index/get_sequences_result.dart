// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sequences_sequence.dart';

/// Result data returned by getSequences.
class const GetSequencesResult({
  final String? database,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? likeAllPatterns,
  final List<String>? likeAnyPatterns,
  final List<String>? notLikeAllPatterns,
  final String? regexPattern,
  final List<String>? schemas,

  /// A list of PostgreSQL sequences retrieved by this data source. Each sequence consists of the fields documented below.
  /// ___
  final List<GetSequencesSequence>? sequences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'id': ?id,
      'likeAllPatterns': ?likeAllPatterns,
      'likeAnyPatterns': ?likeAnyPatterns,
      'notLikeAllPatterns': ?notLikeAllPatterns,
      'regexPattern': ?regexPattern,
      'schemas': ?schemas,
      'sequences': ?switch (sequences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSequencesSequence, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptional(map['database'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      sequences: pulumi.decodeOptional(
        map['sequences'],
        (value) => pulumi.decodeObjectList(value, GetSequencesSequence.fromMap),
      ),
    );
  }
}
