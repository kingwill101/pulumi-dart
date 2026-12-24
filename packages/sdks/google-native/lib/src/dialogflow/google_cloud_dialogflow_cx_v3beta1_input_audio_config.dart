// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_barge_in_config.dart';
import 'google_cloud_dialogflow_cx_v3beta1_input_audio_config_audio_encoding.dart';
import 'google_cloud_dialogflow_cx_v3beta1_input_audio_config_model_variant.dart';

/// Instructs the speech recognizer on how to process the audio content.
class const GoogleCloudDialogflowCxV3beta1InputAudioConfig({
  /// Audio encoding of the audio content to process.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1InputAudioConfigAudioEncoding
  >
  audioEncoding,

  /// Configuration of barge-in behavior during the streaming of input audio.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1BargeInConfig?>?
  bargeInConfig,

  /// Optional. If `true`, Dialogflow returns SpeechWordInfo in StreamingRecognitionResult with information about the recognized speech words, e.g. start and end time offsets. If false or unspecified, Speech doesn't return any word-level information.
  final pulumi.Input<bool?>? enableWordInfo,

  /// Optional. Which Speech model to select for the given request. Select the model best suited to your domain to get best results. If a model is not explicitly specified, then we auto-select a model based on the parameters in the InputAudioConfig. If enhanced speech model is enabled for the agent and an enhanced version of the specified model for the language does not exist, then the speech is recognized using the standard version of the specified model. Refer to [Cloud Speech API documentation](https://cloud.google.com/speech-to-text/docs/basics#select-model) for more details. If you specify a model, the following models typically have the best performance: - phone_call (best for Agent Assist and telephony) - latest_short (best for Dialogflow non-telephony) - command_and_search (best for very short utterances and commands)
  final pulumi.Input<String?>? model,

  /// Optional. Which variant of the Speech model to use.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1InputAudioConfigModelVariant?
  >?
  modelVariant,

  /// Optional. A list of strings containing words and phrases that the speech recognizer should recognize with higher likelihood. See [the Cloud Speech documentation](https://cloud.google.com/speech-to-text/docs/basics#phrase-hints) for more details.
  final pulumi.Input<List<String>?>? phraseHints,

  /// Sample rate (in Hertz) of the audio content sent in the query. Refer to [Cloud Speech API documentation](https://cloud.google.com/speech-to-text/docs/basics) for more details.
  final pulumi.Input<int?>? sampleRateHertz,

  /// Optional. If `false` (default), recognition does not cease until the client closes the stream. If `true`, the recognizer will detect a single spoken utterance in input audio. Recognition ceases when it detects the audio's voice has stopped or paused. In this case, once a detected intent is received, the client should close the stream and start a new request with a new stream as needed. Note: This setting is relevant only for streaming methods.
  final pulumi.Input<bool?>? singleUtterance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioEncoding':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1InputAudioConfigAudioEncoding,
            String
          >(audioEncoding, (value) => value.wireValue),
      'bargeInConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1BargeInConfig,
            Map<String, dynamic>
          >(bargeInConfig, (value) => value.toMap()),
      'enableWordInfo': ?enableWordInfo,
      'model': ?model,
      'modelVariant':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1InputAudioConfigModelVariant,
            String
          >(modelVariant, (value) => value.wireValue),
      'phraseHints': ?phraseHints,
      'sampleRateHertz': ?sampleRateHertz,
      'singleUtterance': ?singleUtterance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioEncoding: pulumi.decodeEnumInput(
        map['audioEncoding'],
        GoogleCloudDialogflowCxV3beta1InputAudioConfigAudioEncoding.fromValue,
      ),
      bargeInConfig: pulumi.decodeOptionalObjectInput(
        map['bargeInConfig'],
        GoogleCloudDialogflowCxV3beta1BargeInConfig.fromMap,
      ),
      enableWordInfo: pulumi.decodeOptionalInput(
        map['enableWordInfo'],
        pulumi.decodeBool,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      modelVariant: pulumi.decodeEnumOptionalInput(
        map['modelVariant'],
        GoogleCloudDialogflowCxV3beta1InputAudioConfigModelVariant.fromValue,
      ),
      phraseHints: pulumi.decodeOptionalInput(
        map['phraseHints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sampleRateHertz: pulumi.decodeOptionalInput(
        map['sampleRateHertz'],
        pulumi.decodeInt,
      ),
      singleUtterance: pulumi.decodeOptionalInput(
        map['singleUtterance'],
        pulumi.decodeBool,
      ),
    );
  }
}
