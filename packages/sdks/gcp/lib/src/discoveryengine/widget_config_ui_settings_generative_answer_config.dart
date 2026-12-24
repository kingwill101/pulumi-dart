// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WidgetConfigUiSettingsGenerativeAnswerConfig({
  /// Whether generated answer contains suggested related questions.
  final pulumi.Input<bool?>? disableRelatedQuestions,

  /// Specifies whether to filter out queries that are adversarial.
  final pulumi.Input<bool?>? ignoreAdversarialQuery,

  /// Specifies whether to filter out queries that are not relevant to the content.
  final pulumi.Input<bool?>? ignoreLowRelevantContent,

  /// Specifies whether to filter out queries that are not answer-seeking.
  /// The default value is `false`. No answer is returned if the search query
  /// is classified as a non-answer seeking query.
  /// If this field is set to `true`, we skip generating answers for
  /// non-answer seeking queries and return fallback messages instead.
  final pulumi.Input<bool?>? ignoreNonAnswerSeekingQuery,

  /// Source of image returned in the answer.
  /// Possible values are: `ALL_AVAILABLE_SOURCES`, `CORPUS_IMAGE_ONLY`, `FIGURE_GENERATION_ONLY`.
  final pulumi.Input<String?>? imageSource,

  /// Language code for Summary. Use language tags defined by
  /// [BCP47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt). Note: This
  /// is an experimental feature.
  final pulumi.Input<String?>? languageCode,

  /// Max rephrase steps. The max number is 5 steps. If not set or
  /// set to &lt; 1, it will be set to 1 by default.
  final pulumi.Input<int?>? maxRephraseSteps,

  /// Text at the beginning of the prompt that instructs the model that generates the answer.
  final pulumi.Input<String?>? modelPromptPreamble,

  /// The model version used to generate the answer.
  final pulumi.Input<String?>? modelVersion,

  /// The number of top results to generate the answer from. Up to 10.
  final pulumi.Input<int?>? resultCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableRelatedQuestions': ?disableRelatedQuestions,
      'ignoreAdversarialQuery': ?ignoreAdversarialQuery,
      'ignoreLowRelevantContent': ?ignoreLowRelevantContent,
      'ignoreNonAnswerSeekingQuery': ?ignoreNonAnswerSeekingQuery,
      'imageSource': ?imageSource,
      'languageCode': ?languageCode,
      'maxRephraseSteps': ?maxRephraseSteps,
      'modelPromptPreamble': ?modelPromptPreamble,
      'modelVersion': ?modelVersion,
      'resultCount': ?resultCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableRelatedQuestions: pulumi.decodeOptionalInput(
        map['disableRelatedQuestions'],
        pulumi.decodeBool,
      ),
      ignoreAdversarialQuery: pulumi.decodeOptionalInput(
        map['ignoreAdversarialQuery'],
        pulumi.decodeBool,
      ),
      ignoreLowRelevantContent: pulumi.decodeOptionalInput(
        map['ignoreLowRelevantContent'],
        pulumi.decodeBool,
      ),
      ignoreNonAnswerSeekingQuery: pulumi.decodeOptionalInput(
        map['ignoreNonAnswerSeekingQuery'],
        pulumi.decodeBool,
      ),
      imageSource: pulumi.decodeOptionalInput(
        map['imageSource'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      maxRephraseSteps: pulumi.decodeOptionalInput(
        map['maxRephraseSteps'],
        pulumi.decodeInt,
      ),
      modelPromptPreamble: pulumi.decodeOptionalInput(
        map['modelPromptPreamble'],
        pulumi.decodeString,
      ),
      modelVersion: pulumi.decodeOptionalInput(
        map['modelVersion'],
        pulumi.decodeString,
      ),
      resultCount: pulumi.decodeOptionalInput(
        map['resultCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
