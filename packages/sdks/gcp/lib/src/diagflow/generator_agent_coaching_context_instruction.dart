// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GeneratorAgentCoachingContextInstruction({
  /// Optional. The action that human agent should take.
  final pulumi.Input<String?>? agentAction,

  /// Optional. The condition of the instruction.
  final pulumi.Input<String?>? condition,

  /// Optional. The detailed description of this instruction.
  final pulumi.Input<String?>? displayDetails,

  /// Optional. Display name for the instruction.
  final pulumi.Input<String?>? displayName,

  /// Optional. The action that system should take.
  final pulumi.Input<String?>? systemAction,

  /// Optional. The trigger event of the instruction.
  /// Possible values are: `END_OF_UTTERANCE`, `MANUAL_CALL`, `CUSTOMER_MESSAGE`, `AGENT_MESSAGE`, `TOOL_CALL_COMPLETION`.
  final pulumi.Input<String?>? triggeringEvent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAction': ?agentAction,
      'condition': ?condition,
      'displayDetails': ?displayDetails,
      'displayName': ?displayName,
      'systemAction': ?systemAction,
      'triggeringEvent': ?triggeringEvent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAction: pulumi.decodeOptionalInput(
        map['agentAction'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      displayDetails: pulumi.decodeOptionalInput(
        map['displayDetails'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      systemAction: pulumi.decodeOptionalInput(
        map['systemAction'],
        pulumi.decodeString,
      ),
      triggeringEvent: pulumi.decodeOptionalInput(
        map['triggeringEvent'],
        pulumi.decodeString,
      ),
    );
  }
}
