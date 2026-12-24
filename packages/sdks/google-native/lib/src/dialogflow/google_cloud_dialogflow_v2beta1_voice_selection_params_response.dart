// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of which voice to use for speech synthesis.
class const GoogleCloudDialogflowV2beta1VoiceSelectionParamsResponse({
  /// Optional. The name of the voice. If not set, the service will choose a voice based on the other parameters such as language_code and ssml_gender. For the list of available voices, please refer to [Supported voices and languages](https://cloud.google.com/text-to-speech/docs/voices).
  required final pulumi.Input<String> name,

  /// Optional. The preferred gender of the voice. If not set, the service will choose a voice based on the other parameters such as language_code and name. Note that this is only a preference, not requirement. If a voice of the appropriate gender is not available, the synthesizer should substitute a voice with a different gender rather than failing the request.
  required final pulumi.Input<String> ssmlGender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'ssmlGender': ssmlGender};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ssmlGender: pulumi.decodeInput(map['ssmlGender'], pulumi.decodeString),
    );
  }
}
