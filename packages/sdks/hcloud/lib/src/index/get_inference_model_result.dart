// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInferenceModel.
class const GetInferenceModelResult({
  /// Category of the Inference Model.
  final String? category,

  /// Context window of the Inference Model in tokens.
  final int? contextSize,

  /// Date of the Inference Model deprecation announcement.
  final String? deprecationAnnounced,

  /// Display name of the Inference Model.
  final String? description,

  /// ID of the Inference Model.
  final int? id,

  /// Whether the Inference Model is deprecated.
  final bool? isDeprecated,

  /// Name of the Inference Model.
  final String? name,

  /// Parameter size of the Inference Model.
  final String? parameterSize,

  /// Quantization of the Inference Model.
  final String? quantization,

  /// Tasks of the Inference Model.
  final List<String>? tasks,

  /// Date of the Inference Model removal. After this date, the Inference Model cannot be used anymore.
  final String? unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'contextSize': ?contextSize,
      'deprecationAnnounced': ?deprecationAnnounced,
      'description': ?description,
      'id': ?id,
      'isDeprecated': ?isDeprecated,
      'name': ?name,
      'parameterSize': ?parameterSize,
      'quantization': ?quantization,
      'tasks': ?tasks,
      'unavailableAfter': ?unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      contextSize: pulumi.decodeOptional(map['contextSize'], pulumi.decodeInt),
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameterSize: pulumi.decodeOptional(
        map['parameterSize'],
        pulumi.decodeString,
      ),
      quantization: pulumi.decodeOptional(
        map['quantization'],
        pulumi.decodeString,
      ),
      tasks: pulumi.decodeOptional(
        map['tasks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unavailableAfter: pulumi.decodeOptional(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
