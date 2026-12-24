// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_terms_pair.dart';
import 'glossary_terms_set.dart';

/// {@template pulumi_translate_v3_glossary_entry_args_doc}
/// The set of arguments for GlossaryEntry.
/// {@endtemplate}
/// {@macro pulumi_translate_v3_glossary_entry_args_doc}
class const GlossaryEntryArgs({
  /// Describes the glossary entry.
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> glossaryId,
  final pulumi.Input<String?>? location,

  /// The resource name of the entry. Format: "projects/*/locations/*/glossaries/*/glossaryEntries/*"
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Used for an unidirectional glossary.
  final pulumi.Input<GlossaryTermsPair?>? termsPair,

  /// Used for an equivalent term sets glossary.
  final pulumi.Input<GlossaryTermsSet?>? termsSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'glossaryId': glossaryId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'termsPair':
          ?pulumi.Input.mapOptionalInputValue<
            GlossaryTermsPair,
            Map<String, dynamic>
          >(termsPair, (value) => value.toMap()),
      'termsSet':
          ?pulumi.Input.mapOptionalInputValue<
            GlossaryTermsSet,
            Map<String, dynamic>
          >(termsSet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      glossaryId: pulumi.decodeInput(map['glossaryId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      termsPair: pulumi.decodeOptionalObjectInput(
        map['termsPair'],
        GlossaryTermsPair.fromMap,
      ),
      termsSet: pulumi.decodeOptionalObjectInput(
        map['termsSet'],
        GlossaryTermsSet.fromMap,
      ),
    );
  }
}
