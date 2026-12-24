// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'media_insights_pipeline_configuration_element_amazon_transcribe_call_analytics_processor_configuration_post_call_analytics_settings.dart';

class const MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfiguration({
  /// Filter for category events to be delivered to insights target.
  final pulumi.Input<List<String>?>? callAnalyticsStreamCategories,

  /// Labels all personally identifiable information (PII) identified in Utterance events.
  final pulumi.Input<String?>? contentIdentificationType,

  /// Redacts all personally identifiable information (PII) identified in Utterance events.
  final pulumi.Input<String?>? contentRedactionType,

  /// Enables partial result stabilization in Utterance events.
  final pulumi.Input<bool?>? enablePartialResultsStabilization,

  /// Filters partial Utterance events from delivery to the insights target.
  final pulumi.Input<bool?>? filterPartialResults,

  /// Language code for the transcription model.
  required final pulumi.Input<String> languageCode,

  /// Name of custom language model for transcription.
  final pulumi.Input<String?>? languageModelName,

  /// Level of stability to use when partial results stabilization is enabled.
  final pulumi.Input<String?>? partialResultsStability,

  /// Types of personally identifiable information (PII) to redact from an Utterance event.
  final pulumi.Input<String?>? piiEntityTypes,

  /// Settings for post call analytics.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfigurationPostCallAnalyticsSettings?
  >?
  postCallAnalyticsSettings,

  /// Method for applying a vocabulary filter to Utterance events.
  final pulumi.Input<String?>? vocabularyFilterMethod,

  /// Name of the custom vocabulary filter to use when processing Utterance events.
  final pulumi.Input<String?>? vocabularyFilterName,

  /// Name of the custom vocabulary to use when processing Utterance events.
  final pulumi.Input<String?>? vocabularyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callAnalyticsStreamCategories': ?callAnalyticsStreamCategories,
      'contentIdentificationType': ?contentIdentificationType,
      'contentRedactionType': ?contentRedactionType,
      'enablePartialResultsStabilization': ?enablePartialResultsStabilization,
      'filterPartialResults': ?filterPartialResults,
      'languageCode': languageCode,
      'languageModelName': ?languageModelName,
      'partialResultsStability': ?partialResultsStability,
      'piiEntityTypes': ?piiEntityTypes,
      'postCallAnalyticsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfigurationPostCallAnalyticsSettings,
            Map<String, dynamic>
          >(postCallAnalyticsSettings, (value) => value.toMap()),
      'vocabularyFilterMethod': ?vocabularyFilterMethod,
      'vocabularyFilterName': ?vocabularyFilterName,
      'vocabularyName': ?vocabularyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callAnalyticsStreamCategories: pulumi.decodeOptionalInput(
        map['callAnalyticsStreamCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contentIdentificationType: pulumi.decodeOptionalInput(
        map['contentIdentificationType'],
        pulumi.decodeString,
      ),
      contentRedactionType: pulumi.decodeOptionalInput(
        map['contentRedactionType'],
        pulumi.decodeString,
      ),
      enablePartialResultsStabilization: pulumi.decodeOptionalInput(
        map['enablePartialResultsStabilization'],
        pulumi.decodeBool,
      ),
      filterPartialResults: pulumi.decodeOptionalInput(
        map['filterPartialResults'],
        pulumi.decodeBool,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      languageModelName: pulumi.decodeOptionalInput(
        map['languageModelName'],
        pulumi.decodeString,
      ),
      partialResultsStability: pulumi.decodeOptionalInput(
        map['partialResultsStability'],
        pulumi.decodeString,
      ),
      piiEntityTypes: pulumi.decodeOptionalInput(
        map['piiEntityTypes'],
        pulumi.decodeString,
      ),
      postCallAnalyticsSettings: pulumi.decodeOptionalObjectInput(
        map['postCallAnalyticsSettings'],
        MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfigurationPostCallAnalyticsSettings
            .fromMap,
      ),
      vocabularyFilterMethod: pulumi.decodeOptionalInput(
        map['vocabularyFilterMethod'],
        pulumi.decodeString,
      ),
      vocabularyFilterName: pulumi.decodeOptionalInput(
        map['vocabularyFilterName'],
        pulumi.decodeString,
      ),
      vocabularyName: pulumi.decodeOptionalInput(
        map['vocabularyName'],
        pulumi.decodeString,
      ),
    );
  }
}
