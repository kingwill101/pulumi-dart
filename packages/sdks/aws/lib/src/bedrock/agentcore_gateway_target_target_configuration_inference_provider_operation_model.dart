// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperationModel({
  /// Model ID or glob pattern that identifies the model (for example, `anthropic.claude-opus-*` or `openai.gpt-oss-*`).
  required final pulumi.Input<String> model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'model': model};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(model: pulumi.decodeInput(map['model'], pulumi.decodeString));
  }
}
