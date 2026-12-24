// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'language_model_input_data_config.dart';

/// Input properties used for looking up and filtering LanguageModel resources.
class const LanguageModelState({
  /// ARN of the LanguageModel.
  final pulumi.Input<String?>? arn,

  /// Name of reference base model.
  final pulumi.Input<String?>? baseModelName,

  /// Input data configuration for the LanguageModel. See `inputDataConfig` Block for details.
  final pulumi.Input<LanguageModelInputDataConfig?>? inputDataConfig,

  /// Language code you selected for your language model. Refer to the [supported languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html) page for accepted codes.
  final pulumi.Input<String?>? languageCode,

  /// Model name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? modelName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the LanguageModel. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'baseModelName': ?baseModelName,
      'inputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LanguageModelInputDataConfig,
            Map<String, dynamic>
          >(inputDataConfig, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'modelName': ?modelName,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      baseModelName: pulumi.decodeOptionalInput(
        map['baseModelName'],
        pulumi.decodeString,
      ),
      inputDataConfig: pulumi.decodeOptionalObjectInput(
        map['inputDataConfig'],
        LanguageModelInputDataConfig.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      modelName: pulumi.decodeOptionalInput(
        map['modelName'],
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
    );
  }
}
