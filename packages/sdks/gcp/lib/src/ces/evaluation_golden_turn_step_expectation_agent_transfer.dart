// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationGoldenTurnStepExpectationAgentTransfer({
  /// (Output)
  /// Display name of the agent.
  final pulumi.Input<String?>? displayName,

  /// The agent to which the conversation is being transferred.
  final pulumi.Input<String?>? targetAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'targetAgent': ?targetAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      targetAgent: pulumi.decodeOptionalInput(
        map['targetAgent'],
        pulumi.decodeString,
      ),
    );
  }
}
