// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getModel.
class const GetModelResult({
  /// Timestamp when the model resource was created, which is also when the training started.
  final String? createTime,

  /// The dataset from which the model is trained, in form of `projects/{project-number-or-id}/locations/{location_id}/datasets/{dataset_id}`
  final String? dataset,

  /// The name of the model to show in the interface. The name can be up to 32 characters long and can consist only of ASCII Latin letters A-Z and a-z, underscores (_), and ASCII digits 0-9.
  final String? displayName,

  /// The resource name of the model, in form of `projects/{project-number-or-id}/locations/{location_id}/models/{model_id}`
  final String? name,

  /// The BCP-47 language code of the source language.
  final String? sourceLanguageCode,

  /// The BCP-47 language code of the target language.
  final String? targetLanguageCode,

  /// Number of examples (sentence pairs) used to test the model.
  final int? testExampleCount,

  /// Number of examples (sentence pairs) used to train the model.
  final int? trainExampleCount,

  /// Timestamp when this model was last updated.
  final String? updateTime,

  /// Number of examples (sentence pairs) used to validate the model.
  final int? validateExampleCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataset': ?dataset,
      'displayName': ?displayName,
      'name': ?name,
      'sourceLanguageCode': ?sourceLanguageCode,
      'targetLanguageCode': ?targetLanguageCode,
      'testExampleCount': ?testExampleCount,
      'trainExampleCount': ?trainExampleCount,
      'updateTime': ?updateTime,
      'validateExampleCount': ?validateExampleCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataset: pulumi.decodeOptional(map['dataset'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sourceLanguageCode: pulumi.decodeOptional(
        map['sourceLanguageCode'],
        pulumi.decodeString,
      ),
      targetLanguageCode: pulumi.decodeOptional(
        map['targetLanguageCode'],
        pulumi.decodeString,
      ),
      testExampleCount: pulumi.decodeOptional(
        map['testExampleCount'],
        pulumi.decodeInt,
      ),
      trainExampleCount: pulumi.decodeOptional(
        map['trainExampleCount'],
        pulumi.decodeInt,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      validateExampleCount: pulumi.decodeOptional(
        map['validateExampleCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
