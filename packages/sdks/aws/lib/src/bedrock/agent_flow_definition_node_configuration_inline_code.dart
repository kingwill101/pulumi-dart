// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationInlineCode({
  /// Code that's executed in your inline code node.
  required final pulumi.Input<String> code,

  /// Programming language used by your inline code node.
  required final pulumi.Input<String> language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'language': language};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
    );
  }
}
