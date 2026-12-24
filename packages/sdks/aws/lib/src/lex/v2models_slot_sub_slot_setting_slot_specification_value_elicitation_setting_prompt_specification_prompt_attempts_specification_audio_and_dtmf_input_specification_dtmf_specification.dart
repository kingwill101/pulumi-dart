// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationDtmfSpecification({
  required final pulumi.Input<String> deletionCharacter,
  required final pulumi.Input<String> endCharacter,
  required final pulumi.Input<int> endTimeoutMs,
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
