// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingSampleUtterance({
  /// The sample utterance that Amazon Lex uses to build its machine-learning model to recognize intents.
  required final pulumi.Input<String> utterance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'utterance': utterance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      utterance: pulumi.decodeInput(map['utterance'], pulumi.decodeString),
    );
  }
}
