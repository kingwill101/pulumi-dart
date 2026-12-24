// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationAudioSpecification({
  /// Time for which a bot waits after the customer stops speaking to assume the utterance is finished.
  required final pulumi.Input<int> endTimeoutMs,

  /// Time for how long Amazon Lex waits before speech input is truncated and the speech is returned to application.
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
