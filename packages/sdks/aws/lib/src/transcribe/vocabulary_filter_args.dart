// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_transcribe_vocabulary_filter_vocabulary_filter_args_doc}
/// The set of arguments for VocabularyFilter.
/// {@endtemplate}
/// {@macro pulumi_transcribe_vocabulary_filter_vocabulary_filter_args_doc}
class const VocabularyFilterArgs({
  /// Language code you selected for your vocabulary filter. Refer to the [supported languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html) page for accepted codes.
  required final pulumi.Input<String> languageCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the VocabularyFilter. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Amazon S3 location (URI) of the text file that contains your custom VocabularyFilter. Conflicts with `words` argument.
  final pulumi.Input<String?>? vocabularyFilterFileUri,

  /// Name of the VocabularyFilter.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vocabularyFilterName,

  /// List of terms to include in the vocabulary. Conflicts with `vocabularyFilterFileUri` argument.
  final pulumi.Input<List<String>?>? words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageCode': languageCode,
      'region': ?region,
      'tags': ?tags,
      'vocabularyFilterFileUri': ?vocabularyFilterFileUri,
      'vocabularyFilterName': vocabularyFilterName,
      'words': ?words,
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
      vocabularyFilterFileUri: pulumi.decodeOptionalInput(
        map['vocabularyFilterFileUri'],
        pulumi.decodeString,
      ),
      vocabularyFilterName: pulumi.decodeInput(
        map['vocabularyFilterName'],
        pulumi.decodeString,
      ),
      words: pulumi.decodeOptionalInput(
        map['words'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
