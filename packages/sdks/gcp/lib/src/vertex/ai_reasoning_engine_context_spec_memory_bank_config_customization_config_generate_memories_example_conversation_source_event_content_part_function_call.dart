// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartFunctionCall({
  /// The function parameters and values in JSON object format.
  final pulumi.Input<String?>? args,

  /// The unique id of the function call.
  final pulumi.Input<String?>? id,

  /// The name of the function to call.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'args': ?args, 'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(map['args'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
