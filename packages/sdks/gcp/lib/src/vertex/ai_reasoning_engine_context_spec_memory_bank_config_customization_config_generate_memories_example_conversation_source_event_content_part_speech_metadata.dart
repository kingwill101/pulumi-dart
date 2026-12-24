// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartSpeechMetadata({
  /// Identifies which speaker is speaking this turn.
  final pulumi.Input<String?>? speaker,

  /// Natural language description of the vocal style (e.g., "cheerful").
  final pulumi.Input<String?>? style,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'speaker': ?speaker, 'style': ?style};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      speaker: pulumi.decodeOptionalInput(map['speaker'], pulumi.decodeString),
      style: pulumi.decodeOptionalInput(map['style'], pulumi.decodeString),
    );
  }
}
