// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfigurationExactResponseFields({
  /// Field name for the answer.
  final pulumi.Input<String?>? answerField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'answerField': ?answerField};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      answerField: pulumi.decodeOptionalInput(
        map['answerField'],
        pulumi.decodeString,
      ),
    );
  }
}
