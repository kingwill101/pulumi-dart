// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_term_term_relations.dart';
import 'glossary_term_timeouts.dart';

/// Input properties used for looking up and filtering GlossaryTerm resources.
class const GlossaryTermState({
  /// Time of glossary term creation.
  final pulumi.Input<String?>? createdAt,

  /// Creator of glossary term.
  final pulumi.Input<String?>? createdBy,

  /// Identifier of domain.
  final pulumi.Input<String?>? domainIdentifier,

  /// Identifier of glossary.
  final pulumi.Input<String?>? glossaryIdentifier,

  /// Long description of entry.
  final pulumi.Input<String?>? longDescription,

  /// Name of glossary term.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Short description of entry.
  final pulumi.Input<String?>? shortDescription,

  /// If glossary term is ENABLED or DISABLED.
  final pulumi.Input<String?>? status,

  /// Object classifying the term relations through the following attributes:
  final pulumi.Input<GlossaryTermTermRelations?>? termRelations,
  final pulumi.Input<GlossaryTermTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'domainIdentifier': ?domainIdentifier,
      'glossaryIdentifier': ?glossaryIdentifier,
      'longDescription': ?longDescription,
      'name': ?name,
      'region': ?region,
      'shortDescription': ?shortDescription,
      'status': ?status,
      'termRelations':
          ?pulumi.Input.mapOptionalInputValue<
            GlossaryTermTermRelations,
            Map<String, dynamic>
          >(termRelations, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            GlossaryTermTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      glossaryIdentifier: pulumi.decodeOptionalInput(
        map['glossaryIdentifier'],
        pulumi.decodeString,
      ),
      longDescription: pulumi.decodeOptionalInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shortDescription: pulumi.decodeOptionalInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      termRelations: pulumi.decodeOptionalObjectInput(
        map['termRelations'],
        GlossaryTermTermRelations.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        GlossaryTermTimeouts.fromMap,
      ),
    );
  }
}
