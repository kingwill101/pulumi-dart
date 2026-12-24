// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationKendraKnowledgeBaseConfiguration({
  /// ARN of the Amazon Kendra index.
  required final pulumi.Input<String> kendraIndexArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kendraIndexArn': kendraIndexArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kendraIndexArn: pulumi.decodeInput(
        map['kendraIndexArn'],
        pulumi.decodeString,
      ),
    );
  }
}
