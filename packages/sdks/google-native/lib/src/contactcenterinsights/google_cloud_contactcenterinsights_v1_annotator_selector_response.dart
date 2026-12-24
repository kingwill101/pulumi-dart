// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_annotator_selector_summarization_config_response.dart';

/// Selector of all available annotators and phrase matchers to run.
class const GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse({
  /// The issue model to run. If not provided, the most recently deployed topic model will be used. The provided issue model will only be used for inference if the issue model is deployed and if run_issue_model_annotator is set to true. If more than one issue model is provided, only the first provided issue model will be used for inference.
  required final pulumi.Input<List<String>> issueModels,

  /// The list of phrase matchers to run. If not provided, all active phrase matchers will be used. If inactive phrase matchers are provided, they will not be used. Phrase matchers will be run only if run_phrase_matcher_annotator is set to true. Format: projects/{project}/locations/{location}/phraseMatchers/{phrase_matcher}
  required final pulumi.Input<List<String>> phraseMatchers,

  /// Whether to run the entity annotator.
  required final pulumi.Input<bool> runEntityAnnotator,

  /// Whether to run the intent annotator.
  required final pulumi.Input<bool> runIntentAnnotator,

  /// Whether to run the interruption annotator.
  required final pulumi.Input<bool> runInterruptionAnnotator,

  /// Whether to run the issue model annotator. A model should have already been deployed for this to take effect.
  required final pulumi.Input<bool> runIssueModelAnnotator,

  /// Whether to run the active phrase matcher annotator(s).
  required final pulumi.Input<bool> runPhraseMatcherAnnotator,

  /// Whether to run the sentiment annotator.
  required final pulumi.Input<bool> runSentimentAnnotator,

  /// Whether to run the silence annotator.
  required final pulumi.Input<bool> runSilenceAnnotator,

  /// Whether to run the summarization annotator.
  required final pulumi.Input<bool> runSummarizationAnnotator,

  /// Configuration for the summarization annotator.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigResponse
  >
  summarizationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issueModels': issueModels,
      'phraseMatchers': phraseMatchers,
      'runEntityAnnotator': runEntityAnnotator,
      'runIntentAnnotator': runIntentAnnotator,
      'runInterruptionAnnotator': runInterruptionAnnotator,
      'runIssueModelAnnotator': runIssueModelAnnotator,
      'runPhraseMatcherAnnotator': runPhraseMatcherAnnotator,
      'runSentimentAnnotator': runSentimentAnnotator,
      'runSilenceAnnotator': runSilenceAnnotator,
      'runSummarizationAnnotator': runSummarizationAnnotator,
      'summarizationConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigResponse,
            Map<String, dynamic>
          >(summarizationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueModels: pulumi.decodeInput(
        map['issueModels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      phraseMatchers: pulumi.decodeInput(
        map['phraseMatchers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runEntityAnnotator: pulumi.decodeInput(
        map['runEntityAnnotator'],
        pulumi.decodeBool,
      ),
      runIntentAnnotator: pulumi.decodeInput(
        map['runIntentAnnotator'],
        pulumi.decodeBool,
      ),
      runInterruptionAnnotator: pulumi.decodeInput(
        map['runInterruptionAnnotator'],
        pulumi.decodeBool,
      ),
      runIssueModelAnnotator: pulumi.decodeInput(
        map['runIssueModelAnnotator'],
        pulumi.decodeBool,
      ),
      runPhraseMatcherAnnotator: pulumi.decodeInput(
        map['runPhraseMatcherAnnotator'],
        pulumi.decodeBool,
      ),
      runSentimentAnnotator: pulumi.decodeInput(
        map['runSentimentAnnotator'],
        pulumi.decodeBool,
      ),
      runSilenceAnnotator: pulumi.decodeInput(
        map['runSilenceAnnotator'],
        pulumi.decodeBool,
      ),
      runSummarizationAnnotator: pulumi.decodeInput(
        map['runSummarizationAnnotator'],
        pulumi.decodeBool,
      ),
      summarizationConfig: pulumi.decodeObjectInput(
        map['summarizationConfig'],
        GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigResponse
            .fromMap,
      ),
    );
  }
}
