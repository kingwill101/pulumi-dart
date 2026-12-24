// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationElementAmazonTranscribeProcessorConfiguration({
  /// Labels all personally identifiable information (PII) identified in Transcript events.
  final pulumi.Input<String?>? contentIdentificationType,

  /// Redacts all personally identifiable information (PII) identified in Transcript events.
  final pulumi.Input<String?>? contentRedactionType,

  /// Enables partial result stabilization in Transcript events.
  final pulumi.Input<bool?>? enablePartialResultsStabilization,

  /// Filters partial Utterance events from delivery to the insights target.
  final pulumi.Input<bool?>? filterPartialResults,

  /// Language code for the transcription model.
  required final pulumi.Input<String> languageCode,

  /// Name of custom language model for transcription.
  final pulumi.Input<String?>? languageModelName,

  /// Level of stability to use when partial results stabilization is enabled.
  final pulumi.Input<String?>? partialResultsStability,

  /// Types of personally identifiable information (PII) to redact from a Transcript event.
  final pulumi.Input<String?>? piiEntityTypes,

  /// Enables speaker partitioning (diarization) in your Transcript events.
  final pulumi.Input<bool?>? showSpeakerLabel,

  /// Method for applying a vocabulary filter to Transcript events.
  final pulumi.Input<String?>? vocabularyFilterMethod,

  /// Name of the custom vocabulary filter to use when processing Transcript events.
  final pulumi.Input<String?>? vocabularyFilterName,

  /// Name of the custom vocabulary to use when processing Transcript events.
  final pulumi.Input<String?>? vocabularyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentIdentificationType': ?contentIdentificationType,
      'contentRedactionType': ?contentRedactionType,
      'enablePartialResultsStabilization': ?enablePartialResultsStabilization,
      'filterPartialResults': ?filterPartialResults,
      'languageCode': languageCode,
      'languageModelName': ?languageModelName,
      'partialResultsStability': ?partialResultsStability,
      'piiEntityTypes': ?piiEntityTypes,
      'showSpeakerLabel': ?showSpeakerLabel,
      'vocabularyFilterMethod': ?vocabularyFilterMethod,
      'vocabularyFilterName': ?vocabularyFilterName,
      'vocabularyName': ?vocabularyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      showSpeakerLabel: pulumi.decodeOptionalInput(
        map['showSpeakerLabel'],
        pulumi.decodeBool,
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
