// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVocabulary.
class const GetVocabularyResult({
  /// ARN of the Vocabulary.
  final String? arn,

  /// The content of the custom vocabulary in plain-text format with a table of values. Each row in the table represents a word or a phrase, described with Phrase, IPA, SoundsLike, and DisplayAs fields. Separate the fields with TAB characters. For more information, see [Create a custom vocabulary using a table](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html#create-vocabulary-table).
  final String? content,

  /// The reason why the custom vocabulary was not created.
  final String? failureReason,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,

  /// The language code of the vocabulary entries. For a list of languages and their corresponding language codes, see [What is Amazon Transcribe?](https://docs.aws.amazon.com/transcribe/latest/dg/transcribe-whatis.html). Valid Values are `ar-AE`, `de-CH`, `de-DE`, `en-AB`, `en-AU`, `en-GB`, `en-IE`, `en-IN`, `en-US`, `en-WL`, `es-ES`, `es-US`, `fr-CA`, `fr-FR`, `hi-IN`, `it-IT`, `ja-JP`, `ko-KR`, `pt-BR`, `pt-PT`, `zh-CN`.
  final String? languageCode,

  /// The timestamp when the custom vocabulary was last modified.
  final String? lastModifiedTime,
  final String? name,
  final String? region,

  /// The current state of the custom vocabulary. Valid values are `CREATION_IN_PROGRESS`, `ACTIVE`, `CREATION_FAILED`, `DELETE_IN_PROGRESS`.
  final String? state,

  /// A map of tags to assign to the Vocabulary.
  final Map<String, String>? tags,

  /// The identifier of the custom vocabulary.
  final String? vocabularyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'content': ?content,
      'failureReason': ?failureReason,
      'id': ?id,
      'instanceId': ?instanceId,
      'languageCode': ?languageCode,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'vocabularyId': ?vocabularyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vocabularyId: pulumi.decodeOptional(
        map['vocabularyId'],
        pulumi.decodeString,
      ),
    );
  }
}
