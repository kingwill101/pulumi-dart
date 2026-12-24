// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_transcribe_medical_vocabulary_medical_vocabulary_args_doc}
/// The set of arguments for MedicalVocabulary.
/// {@endtemplate}
/// {@macro pulumi_transcribe_medical_vocabulary_medical_vocabulary_args_doc}
class const MedicalVocabularyArgs({
  /// Language code you selected for your medical vocabulary. US English (en-US) is the only language supported with Amazon Transcribe Medical.
  required final pulumi.Input<String> languageCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the MedicalVocabulary. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Amazon S3 location (URI) of the text file that contains your custom medical vocabulary.
  required final pulumi.Input<String> vocabularyFileUri,

  /// Name of the Medical Vocabulary.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vocabularyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageCode': languageCode,
      'region': ?region,
      'tags': ?tags,
      'vocabularyFileUri': vocabularyFileUri,
      'vocabularyName': vocabularyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vocabularyFileUri: pulumi.decodeInput(
        map['vocabularyFileUri'],
        pulumi.decodeString,
      ),
      vocabularyName: pulumi.decodeInput(
        map['vocabularyName'],
        pulumi.decodeString,
      ),
    );
  }
}
