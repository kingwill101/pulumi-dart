// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VocabularyFilter resources.
class const VocabularyFilterState({
  /// ARN of the VocabularyFilter.
  final pulumi.Input<String?>? arn,

  /// Generated download URI.
  final pulumi.Input<String?>? downloadUri,

  /// Language code you selected for your vocabulary filter. Refer to the [supported languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html) page for accepted codes.
  final pulumi.Input<String?>? languageCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the VocabularyFilter. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Amazon S3 location (URI) of the text file that contains your custom VocabularyFilter. Conflicts with `words` argument.
  final pulumi.Input<String?>? vocabularyFilterFileUri,

  /// Name of the VocabularyFilter.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vocabularyFilterName,

  /// List of terms to include in the vocabulary. Conflicts with `vocabularyFilterFileUri` argument.
  final pulumi.Input<List<String>?>? words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'downloadUri': ?downloadUri,
      'languageCode': ?languageCode,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vocabularyFilterFileUri': ?vocabularyFilterFileUri,
      'vocabularyFilterName': ?vocabularyFilterName,
      'words': ?words,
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
      vocabularyFilterFileUri: pulumi.decodeOptionalInput(
        map['vocabularyFilterFileUri'],
        pulumi.decodeString,
      ),
      vocabularyFilterName: pulumi.decodeOptionalInput(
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
