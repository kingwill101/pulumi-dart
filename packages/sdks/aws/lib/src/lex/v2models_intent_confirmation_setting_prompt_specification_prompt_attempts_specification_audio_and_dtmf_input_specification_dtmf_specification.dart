// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationDtmfSpecification({
  /// DTMF character that clears the accumulated DTMF digits and immediately ends the input.
  required final pulumi.Input<String> deletionCharacter,

  /// DTMF character that immediately ends input. If the user does not press this character, the input ends after the end timeout.
  required final pulumi.Input<String> endCharacter,

  /// How long the bot should wait after the last DTMF character input before assuming that the input has concluded.
  required final pulumi.Input<int> endTimeoutMs,

  /// Maximum number of DTMF digits allowed in an utterance.
  required final pulumi.Input<int> maxLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionCharacter': deletionCharacter,
      'endCharacter': endCharacter,
      'endTimeoutMs': endTimeoutMs,
      'maxLength': maxLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionCharacter: pulumi.decodeInput(
        map['deletionCharacter'],
        pulumi.decodeString,
      ),
      endCharacter: pulumi.decodeInput(
        map['endCharacter'],
        pulumi.decodeString,
      ),
      endTimeoutMs: pulumi.decodeInput(map['endTimeoutMs'], pulumi.decodeInt),
      maxLength: pulumi.decodeInput(map['maxLength'], pulumi.decodeInt),
    );
  }
}
