// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBotManagementAiAgents({
  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  required final pulumi.Input<String> anthropicAgent,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  required final pulumi.Input<String> googleAgent,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  required final pulumi.Input<String> instinct,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  required final pulumi.Input<String> muse,

  /// Action to apply to one supported personal AI agent.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  required final pulumi.Input<String> openaiAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthropicAgent': anthropicAgent,
      'googleAgent': googleAgent,
      'instinct': instinct,
      'muse': muse,
      'openaiAgent': openaiAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthropicAgent: pulumi.decodeInput(
        map['anthropicAgent'],
        pulumi.decodeString,
      ),
      googleAgent: pulumi.decodeInput(map['googleAgent'], pulumi.decodeString),
      instinct: pulumi.decodeInput(map['instinct'], pulumi.decodeString),
      muse: pulumi.decodeInput(map['muse'], pulumi.decodeString),
      openaiAgent: pulumi.decodeInput(map['openaiAgent'], pulumi.decodeString),
    );
  }
}
