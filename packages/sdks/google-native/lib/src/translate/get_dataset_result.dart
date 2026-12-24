// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataset.
class const GetDatasetResult({
  /// Timestamp when this dataset was created.
  final String? createTime,

  /// The name of the dataset to show in the interface. The name can be up to 32 characters long and can consist only of ASCII Latin letters A-Z and a-z, underscores (_), and ASCII digits 0-9.
  final String? displayName,

  /// The number of examples in the dataset.
  final int? exampleCount,

  /// The resource name of the dataset, in form of `projects/{project-number-or-id}/locations/{location_id}/datasets/{dataset_id}`
  final String? name,

  /// The BCP-47 language code of the source language.
  final String? sourceLanguageCode,

  /// The BCP-47 language code of the target language.
  final String? targetLanguageCode,

  /// Number of test examples (sentence pairs).
  final int? testExampleCount,

  /// Number of training examples (sentence pairs).
  final int? trainExampleCount,

  /// Timestamp when this dataset was last updated.
  final String? updateTime,

  /// Number of validation examples (sentence pairs).
  final int? validateExampleCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'exampleCount': ?exampleCount,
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      exampleCount: pulumi.decodeOptional(
        map['exampleCount'],
        pulumi.decodeInt,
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
