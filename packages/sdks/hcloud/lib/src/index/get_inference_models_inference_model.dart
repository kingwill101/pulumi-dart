// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetInferenceModelsInferenceModel {
  /// Category of the Inference Model.
  final pulumi.Input<String> category;
  /// Context window of the Inference Model in tokens.
  final pulumi.Input<int> contextSize;
  /// Date of the Inference Model deprecation announcement.
  final pulumi.Input<String> deprecationAnnounced;
  /// Display name of the Inference Model.
  final pulumi.Input<String> description;
  /// ID of the Inference Model.
  final pulumi.Input<int> id;
  /// Whether the Inference Model is deprecated.
  final pulumi.Input<bool> isDeprecated;
  /// Name of the Inference Model.
  final pulumi.Input<String> name;
  /// Parameter size of the Inference Model.
  final pulumi.Input<String> parameterSize;
  /// Quantization of the Inference Model.
  final pulumi.Input<String> quantization;
  /// Tasks of the Inference Model.
  final pulumi.Input<List<String>> tasks;
  /// Date of the Inference Model removal. After this date, the Inference Model cannot be used anymore.
  final pulumi.Input<String> unavailableAfter;

  /// Creates a new [GetInferenceModelsInferenceModel].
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
  const GetInferenceModelsInferenceModel({
    required this.category,
    required this.contextSize,
    required this.deprecationAnnounced,
    required this.description,
    required this.id,
    required this.isDeprecated,
    required this.name,
    required this.parameterSize,
    required this.quantization,
    required this.tasks,
    required this.unavailableAfter,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'contextSize': contextSize,
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'id': id,
      'isDeprecated': isDeprecated,
      'name': name,
      'parameterSize': parameterSize,
      'quantization': quantization,
      'tasks': tasks,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory GetInferenceModelsInferenceModel.fromMap(Map<String, dynamic> map) {
    return GetInferenceModelsInferenceModel(
      category: pulumi.Input.fromValue(map['category'] as String),
      contextSize: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['contextSize'])),
      deprecationAnnounced: pulumi.Input.fromValue(map['deprecationAnnounced'] as String),
      description: pulumi.Input.fromValue(map['description'] as String),
      id: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['id'])),
      isDeprecated: pulumi.Input.fromValue(map['isDeprecated'] as bool),
      name: pulumi.Input.fromValue(map['name'] as String),
      parameterSize: pulumi.Input.fromValue(map['parameterSize'] as String),
      quantization: pulumi.Input.fromValue(map['quantization'] as String),
      tasks: pulumi.Input.fromValue((map['tasks'] as List).cast<String>()),
      unavailableAfter: pulumi.Input.fromValue(map['unavailableAfter'] as String),
    );
  }
}
