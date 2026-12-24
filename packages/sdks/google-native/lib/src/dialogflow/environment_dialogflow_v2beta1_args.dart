// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_fulfillment.dart';
import 'google_cloud_dialogflow_v2beta1_text_to_speech_settings.dart';

/// {@template pulumi_dialogflow_v2beta1_environment_dialogflow_v2beta1_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2beta1_environment_dialogflow_v2beta1_args_doc}
class const EnvironmentDialogflowV2beta1Args({
  /// Optional. The agent version loaded into this environment. Supported formats: - `projects//agent/versions/` - `projects//locations//agent/versions/`
  final pulumi.Input<String?>? agentVersion,

  /// Optional. The developer-provided description for this environment. The maximum length is 500 characters. If exceeded, the request is rejected.
  final pulumi.Input<String?>? description,

  /// Required. The unique id of the new environment.
  required final pulumi.Input<String> environmentId,

  /// Optional. The fulfillment settings to use for this environment.
  final pulumi.Input<GoogleCloudDialogflowV2beta1Fulfillment?>? fulfillment,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. Text to speech settings for this environment.
  final pulumi.Input<GoogleCloudDialogflowV2beta1TextToSpeechSettings?>?
  textToSpeechSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'description': ?description,
      'environmentId': environmentId,
      'fulfillment':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1Fulfillment,
            Map<String, dynamic>
          >(fulfillment, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'textToSpeechSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1TextToSpeechSettings,
            Map<String, dynamic>
          >(textToSpeechSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      fulfillment: pulumi.decodeOptionalObjectInput(
        map['fulfillment'],
        GoogleCloudDialogflowV2beta1Fulfillment.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      textToSpeechSettings: pulumi.decodeOptionalObjectInput(
        map['textToSpeechSettings'],
        GoogleCloudDialogflowV2beta1TextToSpeechSettings.fromMap,
      ),
    );
  }
}
