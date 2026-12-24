// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartFunctionResponse({
  /// The id of the function call this response is for.
  final pulumi.Input<String?>? id,

  /// The name of the function to call.
  required final pulumi.Input<String> name,

  /// The function response in JSON object format.
  final pulumi.Input<String?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': name, 'response': ?response};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      response: pulumi.decodeOptionalInput(
        map['response'],
        pulumi.decodeString,
      ),
    );
  }
}
