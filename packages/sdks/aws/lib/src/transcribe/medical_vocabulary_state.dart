// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MedicalVocabulary resources.
class const MedicalVocabularyState({
  /// ARN of the MedicalVocabulary.
  final pulumi.Input<String?>? arn,

  /// Generated download URI.
  final pulumi.Input<String?>? downloadUri,

  /// Language code you selected for your medical vocabulary. US English (en-US) is the only language supported with Amazon Transcribe Medical.
  final pulumi.Input<String?>? languageCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the MedicalVocabulary. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Amazon S3 location (URI) of the text file that contains your custom medical vocabulary.
  final pulumi.Input<String?>? vocabularyFileUri,

  /// Name of the Medical Vocabulary.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vocabularyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'downloadUri': ?downloadUri,
      'languageCode': ?languageCode,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vocabularyFileUri': ?vocabularyFileUri,
      'vocabularyName': ?vocabularyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      downloadUri: pulumi.decodeOptionalInput(
        map['downloadUri'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vocabularyFileUri: pulumi.decodeOptionalInput(
        map['vocabularyFileUri'],
        pulumi.decodeString,
      ),
      vocabularyName: pulumi.decodeOptionalInput(
        map['vocabularyName'],
        pulumi.decodeString,
      ),
    );
  }
}
