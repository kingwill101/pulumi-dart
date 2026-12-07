// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by getInferenceModel.
class GetInferenceModelResult {
  /// Category of the Inference Model.
  final String? category;
  /// Context window of the Inference Model in tokens.
  final int? contextSize;
  /// Date of the Inference Model deprecation announcement.
  final String? deprecationAnnounced;
  /// Display name of the Inference Model.
  final String? description;
  /// ID of the Inference Model.
  final int? id;
  /// Whether the Inference Model is deprecated.
  final bool? isDeprecated;
  /// Name of the Inference Model.
  final String? name;
  /// Parameter size of the Inference Model.
  final String? parameterSize;
  /// Quantization of the Inference Model.
  final String? quantization;
  /// Tasks of the Inference Model.
  final List<String>? tasks;
  /// Date of the Inference Model removal. After this date, the Inference Model cannot be used anymore.
  final String? unavailableAfter;

  /// Creates a new [GetInferenceModelResult].
  /// [category] Category of the Inference Model.
  /// [contextSize] Context window of the Inference Model in tokens.
  /// [deprecationAnnounced] Date of the Inference Model deprecation announcement.
  /// [description] Display name of the Inference Model.
  /// [id] ID of the Inference Model.
  /// [isDeprecated] Whether the Inference Model is deprecated.
  /// [name] Name of the Inference Model.
  /// [parameterSize] Parameter size of the Inference Model.
  /// [quantization] Quantization of the Inference Model.
  /// [tasks] Tasks of the Inference Model.
  /// [unavailableAfter] Date of the Inference Model removal. After this date, the Inference Model cannot be used anymore.
  const GetInferenceModelResult({
    this.category,
    this.contextSize,
    this.deprecationAnnounced,
    this.description,
    this.id,
    this.isDeprecated,
    this.name,
    this.parameterSize,
    this.quantization,
    this.tasks,
    this.unavailableAfter,
  });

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

  factory GetInferenceModelResult.fromMap(Map<String, dynamic> map) {
    return GetInferenceModelResult(
      category: (() { final guardedValue = map['category']; if (guardedValue == null) return null; return guardedValue as String; })(),
      contextSize: (() { final guardedValue = map['contextSize']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      deprecationAnnounced: (() { final guardedValue = map['deprecationAnnounced']; if (guardedValue == null) return null; return guardedValue as String; })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      isDeprecated: (() { final guardedValue = map['isDeprecated']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      parameterSize: (() { final guardedValue = map['parameterSize']; if (guardedValue == null) return null; return guardedValue as String; })(),
      quantization: (() { final guardedValue = map['quantization']; if (guardedValue == null) return null; return guardedValue as String; })(),
      tasks: (() { final guardedValue = map['tasks']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      unavailableAfter: (() { final guardedValue = map['unavailableAfter']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
