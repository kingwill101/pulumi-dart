// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecSourceCodeSpecAgentConfigSourceAdkConfig({
  /// Required. The value of the ADK config in JSON format.
  required final pulumi.Input<String> jsonConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonConfig': jsonConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonConfig: pulumi.decodeInput(map['jsonConfig'], pulumi.decodeString),
    );
  }
}
