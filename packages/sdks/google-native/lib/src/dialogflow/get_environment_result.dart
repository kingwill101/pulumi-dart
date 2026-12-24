// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_fulfillment_response.dart';
import 'google_cloud_dialogflow_v2_text_to_speech_settings_response.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// Optional. The agent version loaded into this environment. Supported formats: - `projects//agent/versions/` - `projects//locations//agent/versions/`
  final String? agentVersion,

  /// Optional. The developer-provided description for this environment. The maximum length is 500 characters. If exceeded, the request is rejected.
  final String? description,

  /// Optional. The fulfillment settings to use for this environment.
  final GoogleCloudDialogflowV2FulfillmentResponse? fulfillment,

  /// The unique identifier of this agent environment. Supported formats: - `projects//agent/environments/` - `projects//locations//agent/environments/` The environment ID for the default environment is `-`.
  final String? name,

  /// The state of this environment. This field is read-only, i.e., it cannot be set by create and update methods.
  final String? state,

  /// Optional. Text to speech settings for this environment.
  final GoogleCloudDialogflowV2TextToSpeechSettingsResponse?
  textToSpeechSettings,

  /// The last update time of this environment. This field is read-only, i.e., it cannot be set by create and update methods.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'description': ?description,
      'fulfillment': ?fulfillment?.toMap(),
      'name': ?name,
      'state': ?state,
      'textToSpeechSettings': ?textToSpeechSettings?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fulfillment: pulumi.decodeNullableObject(
        map['fulfillment'],
        GoogleCloudDialogflowV2FulfillmentResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      textToSpeechSettings: pulumi.decodeNullableObject(
        map['textToSpeechSettings'],
        GoogleCloudDialogflowV2TextToSpeechSettingsResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
