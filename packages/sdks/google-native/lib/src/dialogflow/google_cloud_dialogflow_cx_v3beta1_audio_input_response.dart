// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_input_audio_config_response.dart';

/// Represents the natural speech audio to be processed.
class const GoogleCloudDialogflowCxV3beta1AudioInputResponse({
  /// The natural language speech audio to be processed. A single request can contain up to 2 minutes of speech audio data. The transcribed text cannot contain more than 256 bytes. For non-streaming audio detect intent, both `config` and `audio` must be provided. For streaming audio detect intent, `config` must be provided in the first request and `audio` must be provided in all following requests.
  required final pulumi.Input<String> audio,

  /// Instructs the speech recognizer how to process the speech audio.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1InputAudioConfigResponse
  >
  config,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio': audio,
      'config':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1InputAudioConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeInput(map['audio'], pulumi.decodeString),
      config: pulumi.decodeObjectInput(
        map['config'],
        GoogleCloudDialogflowCxV3beta1InputAudioConfigResponse.fromMap,
      ),
    );
  }
}
