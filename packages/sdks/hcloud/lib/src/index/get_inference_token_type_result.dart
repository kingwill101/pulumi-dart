// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInferenceTokenType.
class const GetInferenceTokenTypeResult({
  /// Whether Inference Tokens of this type can currently be created.
  final bool? available,

  /// Date of the Inference Token Type deprecation announcement.
  final String? deprecationAnnounced,

  /// Description of the Inference Token Type.
  final String? description,

  /// ID of the Inference Token Type.
  final int? id,

  /// Whether the Inference Token Type is deprecated.
  final bool? isDeprecated,

  /// How an Inference Token of this type is billed.
  final String? kind,

  /// Name of the Inference Token Type.
  final String? name,

  /// Date of the Inference Token Type removal. After this date, the Inference Token Type cannot be used anymore.
  final String? unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': ?available,
      'deprecationAnnounced': ?deprecationAnnounced,
      'description': ?description,
      'id': ?id,
      'isDeprecated': ?isDeprecated,
      'kind': ?kind,
      'name': ?name,
      'unavailableAfter': ?unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeOptional(map['available'], pulumi.decodeBool),
      deprecationAnnounced: pulumi.decodeOptional(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeOptional(
        map['isDeprecated'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeOptional(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
