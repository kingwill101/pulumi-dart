// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartExecutableCode({
  /// The code to be executed.
  required final pulumi.Input<String> code,

  /// Unique identifier of the ExecutableCode part.
  final pulumi.Input<String?>? id,

  /// Supported programming languages for the generated code. Possible values: ["LANGUAGE_UNSPECIFIED", "PYTHON", "BASH"]
  required final pulumi.Input<String> language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'id': ?id, 'language': language};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
    );
  }
}
