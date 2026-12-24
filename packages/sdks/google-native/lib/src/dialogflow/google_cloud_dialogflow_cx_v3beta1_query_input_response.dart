// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_audio_input_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_dtmf_input_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_event_input_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_intent_input_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_text_input_response.dart';

/// Represents the query input. It can contain one of: 1. A conversational query in the form of text. 2. An intent query that specifies which intent to trigger. 3. Natural language speech audio to be processed. 4. An event to be triggered. 5. DTMF digits to invoke an intent and fill in parameter value.
class const GoogleCloudDialogflowCxV3beta1QueryInputResponse({
  /// The natural language speech audio to be processed.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1AudioInputResponse>
  audio,

  /// The DTMF event to be handled.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1DtmfInputResponse>
  dtmf,

  /// The event to be triggered.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1EventInputResponse>
  event,

  /// The intent to be triggered.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1IntentInputResponse>
  intent,

  /// The language of the input. See [Language Support](https://cloud.google.com/dialogflow/cx/docs/reference/language) for a list of the currently supported language codes. Note that queries in the same session do not necessarily need to specify the same language.
  required final pulumi.Input<String> languageCode,

  /// The natural language text to be processed.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1TextInputResponse>
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1AudioInputResponse,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'dtmf':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1DtmfInputResponse,
            Map<String, dynamic>
          >(dtmf, (value) => value.toMap()),
      'event':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1EventInputResponse,
            Map<String, dynamic>
          >(event, (value) => value.toMap()),
      'intent':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1IntentInputResponse,
            Map<String, dynamic>
          >(intent, (value) => value.toMap()),
      'languageCode': languageCode,
      'text':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1TextInputResponse,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeObjectInput(
        map['audio'],
        GoogleCloudDialogflowCxV3beta1AudioInputResponse.fromMap,
      ),
      dtmf: pulumi.decodeObjectInput(
        map['dtmf'],
        GoogleCloudDialogflowCxV3beta1DtmfInputResponse.fromMap,
      ),
      event: pulumi.decodeObjectInput(
        map['event'],
        GoogleCloudDialogflowCxV3beta1EventInputResponse.fromMap,
      ),
      intent: pulumi.decodeObjectInput(
        map['intent'],
        GoogleCloudDialogflowCxV3beta1IntentInputResponse.fromMap,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeObjectInput(
        map['text'],
        GoogleCloudDialogflowCxV3beta1TextInputResponse.fromMap,
      ),
    );
  }
}
