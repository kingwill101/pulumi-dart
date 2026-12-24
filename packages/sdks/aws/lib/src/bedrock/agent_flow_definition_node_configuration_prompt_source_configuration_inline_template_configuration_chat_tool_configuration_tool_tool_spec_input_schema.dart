// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfigurationToolToolSpecInputSchema({
  /// JSON object defining the input schema for the tool.
  final pulumi.Input<String?>? json,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'json': ?json};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      json: pulumi.decodeOptionalInput(map['json'], pulumi.decodeString),
    );
  }
}
