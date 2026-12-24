import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The preferred gender of the voice. If not set, the service will choose a voice based on the other parameters such as language_code and name. Note that this is only a preference, not requirement. If a voice of the appropriate gender is not available, the synthesizer should substitute a voice with a different gender rather than failing the request.
enum GoogleCloudDialogflowV2beta1VoiceSelectionParamsSsmlGender(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ssmlVoiceGenderUnspecified("SSML_VOICE_GENDER_UNSPECIFIED"),
  ssmlVoiceGenderMale("SSML_VOICE_GENDER_MALE"),
  ssmlVoiceGenderFemale("SSML_VOICE_GENDER_FEMALE"),
  ssmlVoiceGenderNeutral("SSML_VOICE_GENDER_NEUTRAL");

  static GoogleCloudDialogflowV2beta1VoiceSelectionParamsSsmlGender fromValue(
    String value,
  ) => switch (value) {
    "SSML_VOICE_GENDER_UNSPECIFIED" => .ssmlVoiceGenderUnspecified,
    "SSML_VOICE_GENDER_MALE" => .ssmlVoiceGenderMale,
    "SSML_VOICE_GENDER_FEMALE" => .ssmlVoiceGenderFemale,
    "SSML_VOICE_GENDER_NEUTRAL" => .ssmlVoiceGenderNeutral,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1VoiceSelectionParamsSsmlGender value: $value',
    ),
  };
}
