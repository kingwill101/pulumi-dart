// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_voice_selection_params_ssml_gender.dart';

/// Description of which voice to use for speech synthesis.
class const GoogleCloudDialogflowV2VoiceSelectionParams({
  /// Optional. The name of the voice. If not set, the service will choose a voice based on the other parameters such as language_code and ssml_gender.
  final pulumi.Input<String?>? name,

  /// Optional. The preferred gender of the voice. If not set, the service will choose a voice based on the other parameters such as language_code and name. Note that this is only a preference, not requirement. If a voice of the appropriate gender is not available, the synthesizer should substitute a voice with a different gender rather than failing the request.
  final pulumi.Input<GoogleCloudDialogflowV2VoiceSelectionParamsSsmlGender?>?
  ssmlGender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'ssmlGender':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2VoiceSelectionParamsSsmlGender,
            String
          >(ssmlGender, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ssmlGender: pulumi.decodeEnumOptionalInput(
        map['ssmlGender'],
        GoogleCloudDialogflowV2VoiceSelectionParamsSsmlGender.fromValue,
      ),
    );
  }
}
