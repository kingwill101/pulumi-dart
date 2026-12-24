// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInferenceModelsInferenceModel({
  /// Category of the Inference Model.
  required final pulumi.Input<String> category,

  /// Context window of the Inference Model in tokens.
  required final pulumi.Input<int> contextSize,

  /// Date of the Inference Model deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// Display name of the Inference Model.
  required final pulumi.Input<String> description,

  /// ID of the Inference Model.
  required final pulumi.Input<int> id,

  /// Whether the Inference Model is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// Name of the Inference Model.
  required final pulumi.Input<String> name,

  /// Parameter size of the Inference Model.
  required final pulumi.Input<String> parameterSize,

  /// Quantization of the Inference Model.
  required final pulumi.Input<String> quantization,

  /// Tasks of the Inference Model.
  required final pulumi.Input<List<String>> tasks,

  /// Date of the Inference Model removal. After this date, the Inference Model cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      contextSize: pulumi.decodeInput(map['contextSize'], pulumi.decodeInt),
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterSize: pulumi.decodeInput(
        map['parameterSize'],
        pulumi.decodeString,
      ),
      quantization: pulumi.decodeInput(
        map['quantization'],
        pulumi.decodeString,
      ),
      tasks: pulumi.decodeInput(
        map['tasks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
