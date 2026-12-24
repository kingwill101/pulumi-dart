// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_stt_config_gemini_asr_config.dart';

class const ConversationProfileSttConfig({
  /// Audio encoding of the audio content to process.
  /// Possible values are: `AUDIO_ENCODING_UNSPECIFIED`, `AUDIO_ENCODING_LINEAR_16`, `AUDIO_ENCODING_FLAC`, `AUDIO_ENCODING_MULAW`, `AUDIO_ENCODING_AMR`, `AUDIO_ENCODING_AMR_WB`, `AUDIO_ENCODING_OGG_OPUS`, `AUDIO_ENCODING_SPEEX_WITH_HEADER_BYTE`.
  final pulumi.Input<String?>? audioEncoding,

  /// If true, Dialogflow returns SpeechWordInfo in StreamingRecognitionResult with information about the recognized speech words.
  final pulumi.Input<bool?>? enableWordInfo,

  /// Configuration for using Gemini ASR models served via Vertex AI, overriding the default Gemini ASR model or providing additional advanced parameters. This field is only used when `useGeminiAsr` is true.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileSttConfigGeminiAsrConfig?>?
  geminiAsrConfig,

  /// The language of the supplied audio.
  final pulumi.Input<String?>? languageCode,

  /// Which Speech model to select.
  /// Leave this field unspecified to use Agent Speech settings for model selection.
  final pulumi.Input<String?>? model,

  /// Sample rate (in Hertz) of the audio content sent in the query.
  final pulumi.Input<int?>? sampleRateHertz,

  /// The speech model used in speech to text.
  /// Possible values are: `SPEECH_MODEL_VARIANT_UNSPECIFIED`, `USE_BEST_AVAILABLE`, `USE_STANDARD`, `USE_ENHANCED`.
  final pulumi.Input<String?>? speechModelVariant,

  /// If true, Gemini ASR will be used for transcription instead of Cloud Speech-to-Text.
  final pulumi.Input<bool?>? useGeminiAsr,

  /// Use timeout based endpointing, interpreting endpointer sensitivity as seconds of timeout value.
  final pulumi.Input<bool?>? useTimeoutBasedEndpointing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioEncoding': ?audioEncoding,
      'enableWordInfo': ?enableWordInfo,
      'geminiAsrConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileSttConfigGeminiAsrConfig,
            Map<String, dynamic>
          >(geminiAsrConfig, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'model': ?model,
      'sampleRateHertz': ?sampleRateHertz,
      'speechModelVariant': ?speechModelVariant,
      'useGeminiAsr': ?useGeminiAsr,
      'useTimeoutBasedEndpointing': ?useTimeoutBasedEndpointing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioEncoding: pulumi.decodeOptionalInput(
        map['audioEncoding'],
        pulumi.decodeString,
      ),
      enableWordInfo: pulumi.decodeOptionalInput(
        map['enableWordInfo'],
        pulumi.decodeBool,
      ),
      geminiAsrConfig: pulumi.decodeOptionalObjectInput(
        map['geminiAsrConfig'],
        ConversationProfileSttConfigGeminiAsrConfig.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      sampleRateHertz: pulumi.decodeOptionalInput(
        map['sampleRateHertz'],
        pulumi.decodeInt,
      ),
      speechModelVariant: pulumi.decodeOptionalInput(
        map['speechModelVariant'],
        pulumi.decodeString,
      ),
      useGeminiAsr: pulumi.decodeOptionalInput(
        map['useGeminiAsr'],
        pulumi.decodeBool,
      ),
      useTimeoutBasedEndpointing: pulumi.decodeOptionalInput(
        map['useTimeoutBasedEndpointing'],
        pulumi.decodeBool,
      ),
    );
  }
}
