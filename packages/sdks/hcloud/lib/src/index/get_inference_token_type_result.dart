// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by getInferenceTokenType.
class GetInferenceTokenTypeResult {
  /// Whether Inference Tokens of this type can currently be created.
  final bool? available;
  /// Date of the Inference Token Type deprecation announcement.
  final String? deprecationAnnounced;
  /// Description of the Inference Token Type.
  final String? description;
  /// ID of the Inference Token Type.
  final int? id;
  /// Whether the Inference Token Type is deprecated.
  final bool? isDeprecated;
  /// How an Inference Token of this type is billed.
  final String? kind;
  /// Name of the Inference Token Type.
  final String? name;
  /// Date of the Inference Token Type removal. After this date, the Inference Token Type cannot be used anymore.
  final String? unavailableAfter;

  /// Creates a new [GetInferenceTokenTypeResult].
  /// [available] Whether Inference Tokens of this type can currently be created.
  /// [deprecationAnnounced] Date of the Inference Token Type deprecation announcement.
  /// [description] Description of the Inference Token Type.
  /// [id] ID of the Inference Token Type.
  /// [isDeprecated] Whether the Inference Token Type is deprecated.
  /// [kind] How an Inference Token of this type is billed.
  /// [name] Name of the Inference Token Type.
  /// [unavailableAfter] Date of the Inference Token Type removal. After this date, the Inference Token Type cannot be used anymore.
  const GetInferenceTokenTypeResult({
    this.available,
    this.deprecationAnnounced,
    this.description,
    this.id,
    this.isDeprecated,
    this.kind,
    this.name,
    this.unavailableAfter,
  });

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

  factory GetInferenceTokenTypeResult.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenTypeResult(
      available: (() { final guardedValue = map['available']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      deprecationAnnounced: (() { final guardedValue = map['deprecationAnnounced']; if (guardedValue == null) return null; return guardedValue as String; })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      isDeprecated: (() { final guardedValue = map['isDeprecated']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      kind: (() { final guardedValue = map['kind']; if (guardedValue == null) return null; return guardedValue as String; })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      unavailableAfter: (() { final guardedValue = map['unavailableAfter']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
