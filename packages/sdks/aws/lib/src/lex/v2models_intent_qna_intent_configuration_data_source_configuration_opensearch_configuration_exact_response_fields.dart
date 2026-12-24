// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfigurationExactResponseFields({
  /// Field name for the answer.
  required final pulumi.Input<String> answerField,

  /// Field name for the question.
  required final pulumi.Input<String> questionField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'answerField': answerField,
      'questionField': questionField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      answerField: pulumi.decodeInput(map['answerField'], pulumi.decodeString),
      questionField: pulumi.decodeInput(
        map['questionField'],
        pulumi.decodeString,
      ),
    );
  }
}
