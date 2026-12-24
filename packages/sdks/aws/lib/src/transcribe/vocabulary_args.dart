// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_transcribe_vocabulary_vocabulary_args_doc}
/// The set of arguments for Vocabulary.
/// {@endtemplate}
/// {@macro pulumi_transcribe_vocabulary_vocabulary_args_doc}
class const VocabularyArgs({
  /// Language code you selected for your vocabulary.
  required final pulumi.Input<String> languageCode,

  /// List of terms to include in the vocabulary. Conflicts with `vocabularyFileUri`
  final pulumi.Input<List<String>?>? phrases,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the Vocabulary. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Amazon S3 location (URI) of the text file that contains your custom vocabulary. Conflicts wth `phrases`.
  final pulumi.Input<String?>? vocabularyFileUri,

  /// Name of the Vocabulary.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vocabularyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageCode': languageCode,
      'phrases': ?phrases,
      'region': ?region,
      'tags': ?tags,
      'vocabularyFileUri': ?vocabularyFileUri,
      'vocabularyName': vocabularyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      phrases: pulumi.decodeOptionalInput(
        map['phrases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vocabularyFileUri: pulumi.decodeOptionalInput(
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
