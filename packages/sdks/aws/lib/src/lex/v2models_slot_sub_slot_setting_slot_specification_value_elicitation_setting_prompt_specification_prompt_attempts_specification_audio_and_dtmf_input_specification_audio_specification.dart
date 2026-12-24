// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationAudioSpecification({
  required final pulumi.Input<int> endTimeoutMs,
  required final pulumi.Input<int> maxLengthMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeoutMs': endTimeoutMs,
      'maxLengthMs': maxLengthMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeoutMs: pulumi.decodeInput(map['endTimeoutMs'], pulumi.decodeInt),
      maxLengthMs: pulumi.decodeInput(map['maxLengthMs'], pulumi.decodeInt),
    );
  }
}
