// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'language_model_input_data_config.dart';

/// {@template pulumi_transcribe_language_model_language_model_args_doc}
/// The set of arguments for LanguageModel.
/// {@endtemplate}
/// {@macro pulumi_transcribe_language_model_language_model_args_doc}
class const LanguageModelArgs({
  /// Name of reference base model.
  required final pulumi.Input<String> baseModelName,

  /// Input data configuration for the LanguageModel. See `inputDataConfig` Block for details.
  required final pulumi.Input<LanguageModelInputDataConfig> inputDataConfig,

  /// Language code you selected for your language model. Refer to the [supported languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html) page for accepted codes.
  required final pulumi.Input<String> languageCode,

  /// Model name.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> modelName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the LanguageModel. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseModelName': baseModelName,
      'inputDataConfig':
          pulumi.Input.mapInputValue<
            LanguageModelInputDataConfig,
            Map<String, dynamic>
          >(inputDataConfig, (value) => value.toMap()),
      'languageCode': languageCode,
      'modelName': modelName,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseModelName: pulumi.decodeInput(
        map['baseModelName'],
        pulumi.decodeString,
      ),
      inputDataConfig: pulumi.decodeObjectInput(
        map['inputDataConfig'],
        LanguageModelInputDataConfig.fromMap,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
