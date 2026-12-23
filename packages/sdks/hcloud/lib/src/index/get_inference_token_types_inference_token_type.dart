// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetInferenceTokenTypesInferenceTokenType {
  /// Whether Inference Tokens of this type can currently be created.
  final pulumi.Input<bool> available;
  /// Date of the Inference Token Type deprecation announcement.
  final pulumi.Input<String> deprecationAnnounced;
  /// Description of the Inference Token Type.
  final pulumi.Input<String> description;
  /// ID of the Inference Token Type.
  final pulumi.Input<int> id;
  /// Whether the Inference Token Type is deprecated.
  final pulumi.Input<bool> isDeprecated;
  /// How an Inference Token of this type is billed.
  final pulumi.Input<String> kind;
  /// Name of the Inference Token Type.
  final pulumi.Input<String> name;
  /// Date of the Inference Token Type removal. After this date, the Inference Token Type cannot be used anymore.
  final pulumi.Input<String> unavailableAfter;

  /// Creates a new [GetInferenceTokenTypesInferenceTokenType].
  /// [available] Whether Inference Tokens of this type can currently be created.
  /// [deprecationAnnounced] Date of the Inference Token Type deprecation announcement.
  /// [description] Description of the Inference Token Type.
  /// [id] ID of the Inference Token Type.
  /// [isDeprecated] Whether the Inference Token Type is deprecated.
  /// [kind] How an Inference Token of this type is billed.
  /// [name] Name of the Inference Token Type.
  /// [unavailableAfter] Date of the Inference Token Type removal. After this date, the Inference Token Type cannot be used anymore.
  const GetInferenceTokenTypesInferenceTokenType({
    required this.available,
    required this.deprecationAnnounced,
    required this.description,
    required this.id,
    required this.isDeprecated,
    required this.kind,
    required this.name,
    required this.unavailableAfter,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'id': id,
      'isDeprecated': isDeprecated,
      'kind': kind,
      'name': name,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory GetInferenceTokenTypesInferenceTokenType.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenTypesInferenceTokenType(
      available: pulumi.Input.fromValue(map['available'] as bool),
      deprecationAnnounced: pulumi.Input.fromValue(map['deprecationAnnounced'] as String),
      description: pulumi.Input.fromValue(map['description'] as String),
      id: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['id'])),
      isDeprecated: pulumi.Input.fromValue(map['isDeprecated'] as bool),
      kind: pulumi.Input.fromValue(map['kind'] as String),
      name: pulumi.Input.fromValue(map['name'] as String),
      unavailableAfter: pulumi.Input.fromValue(map['unavailableAfter'] as String),
    );
  }
}
