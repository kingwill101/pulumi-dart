// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_audio_input.dart';
import 'google_cloud_dialogflow_cx_v3_dtmf_input.dart';
import 'google_cloud_dialogflow_cx_v3_event_input.dart';
import 'google_cloud_dialogflow_cx_v3_intent_input.dart';
import 'google_cloud_dialogflow_cx_v3_text_input.dart';

/// Represents the query input. It can contain one of: 1. A conversational query in the form of text. 2. An intent query that specifies which intent to trigger. 3. Natural language speech audio to be processed. 4. An event to be triggered. 5. DTMF digits to invoke an intent and fill in parameter value.
class const GoogleCloudDialogflowCxV3QueryInput({
  /// The natural language speech audio to be processed.
  final pulumi.Input<GoogleCloudDialogflowCxV3AudioInput?>? audio,

  /// The DTMF event to be handled.
  final pulumi.Input<GoogleCloudDialogflowCxV3DtmfInput?>? dtmf,

  /// The event to be triggered.
  final pulumi.Input<GoogleCloudDialogflowCxV3EventInput?>? event,

  /// The intent to be triggered.
  final pulumi.Input<GoogleCloudDialogflowCxV3IntentInput?>? intent,

  /// The language of the input. See [Language Support](https://cloud.google.com/dialogflow/cx/docs/reference/language) for a list of the currently supported language codes. Note that queries in the same session do not necessarily need to specify the same language.
  required final pulumi.Input<String> languageCode,

  /// The natural language text to be processed.
  final pulumi.Input<GoogleCloudDialogflowCxV3TextInput?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3AudioInput,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'dtmf':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3DtmfInput,
            Map<String, dynamic>
          >(dtmf, (value) => value.toMap()),
      'event':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3EventInput,
            Map<String, dynamic>
          >(event, (value) => value.toMap()),
      'intent':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3IntentInput,
            Map<String, dynamic>
          >(intent, (value) => value.toMap()),
      'languageCode': languageCode,
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3TextInput,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        GoogleCloudDialogflowCxV3AudioInput.fromMap,
      ),
      dtmf: pulumi.decodeOptionalObjectInput(
        map['dtmf'],
        GoogleCloudDialogflowCxV3DtmfInput.fromMap,
      ),
      event: pulumi.decodeOptionalObjectInput(
        map['event'],
        GoogleCloudDialogflowCxV3EventInput.fromMap,
      ),
      intent: pulumi.decodeOptionalObjectInput(
        map['intent'],
        GoogleCloudDialogflowCxV3IntentInput.fromMap,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        GoogleCloudDialogflowCxV3TextInput.fromMap,
      ),
    );
  }
}
