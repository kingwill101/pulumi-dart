// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_terms_pair_response.dart';
import 'glossary_terms_set_response.dart';

/// Result data returned by getGlossaryEntry.
class const GetGlossaryEntryResult({
  /// Describes the glossary entry.
  final String? description,

  /// The resource name of the entry. Format: "projects/*/locations/*/glossaries/*/glossaryEntries/*"
  final String? name,

  /// Used for an unidirectional glossary.
  final GlossaryTermsPairResponse? termsPair,

  /// Used for an equivalent term sets glossary.
  final GlossaryTermsSetResponse? termsSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'termsPair': ?termsPair?.toMap(),
      'termsSet': ?termsSet?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      termsPair: pulumi.decodeNullableObject(
        map['termsPair'],
        GlossaryTermsPairResponse.fromMap,
      ),
      termsSet: pulumi.decodeNullableObject(
        map['termsSet'],
        GlossaryTermsSetResponse.fromMap,
      ),
    );
  }
}
