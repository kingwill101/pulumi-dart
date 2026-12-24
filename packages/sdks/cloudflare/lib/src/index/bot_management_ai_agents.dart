// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BotManagementAiAgents({
  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? anthropicAgent,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? googleAgent,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? instinct,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? muse,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? openaiAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthropicAgent': ?anthropicAgent,
      'googleAgent': ?googleAgent,
      'instinct': ?instinct,
      'muse': ?muse,
      'openaiAgent': ?openaiAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthropicAgent: pulumi.decodeOptionalInput(
        map['anthropicAgent'],
        pulumi.decodeString,
      ),
      googleAgent: pulumi.decodeOptionalInput(
        map['googleAgent'],
        pulumi.decodeString,
      ),
      instinct: pulumi.decodeOptionalInput(
        map['instinct'],
        pulumi.decodeString,
      ),
      muse: pulumi.decodeOptionalInput(map['muse'], pulumi.decodeString),
      openaiAgent: pulumi.decodeOptionalInput(
        map['openaiAgent'],
        pulumi.decodeString,
      ),
    );
  }
}
