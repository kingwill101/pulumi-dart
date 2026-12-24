// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentTextToSpeechSettingsSynthesizeSpeechConfigVoice({
  /// The name of the voice.
  final pulumi.Input<String?>? name,

  /// The preferred gender of the voice.
  /// Possible values are: `SSML_VOICE_GENDER_UNSPECIFIED`, `SSML_VOICE_GENDER_MALE`, `SSML_VOICE_GENDER_FEMALE`, `SSML_VOICE_GENDER_NEUTRAL`.
  final pulumi.Input<String?>? ssmlGender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'ssmlGender': ?ssmlGender};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ssmlGender: pulumi.decodeOptionalInput(
        map['ssmlGender'],
        pulumi.decodeString,
      ),
    );
  }
}
