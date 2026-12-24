// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes({
  /// Whether audio input is allowed.
  required final pulumi.Input<bool> allowAudioInput,

  /// Whether DTMF input is allowed.
  required final pulumi.Input<bool> allowDtmfInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAudioInput': allowAudioInput,
      'allowDtmfInput': allowDtmfInput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAudioInput: pulumi.decodeInput(
        map['allowAudioInput'],
        pulumi.decodeBool,
      ),
      allowDtmfInput: pulumi.decodeInput(
        map['allowDtmfInput'],
        pulumi.decodeBool,
      ),
    );
  }
}
