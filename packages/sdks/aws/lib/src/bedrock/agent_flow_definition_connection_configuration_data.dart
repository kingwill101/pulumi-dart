// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionConnectionConfigurationData({
  /// Name of the output in the source node that the connection begins from.
  required final pulumi.Input<String> sourceOutput,

  /// Name of the input in the target node that the connection ends at.
  required final pulumi.Input<String> targetInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceOutput': sourceOutput,
      'targetInput': targetInput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceOutput: pulumi.decodeInput(
        map['sourceOutput'],
        pulumi.decodeString,
      ),
      targetInput: pulumi.decodeInput(map['targetInput'], pulumi.decodeString),
    );
  }
}
