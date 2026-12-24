// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolGoogleSearchToolPromptConfig({
  /// Optional. Defines the prompt used for the system instructions when interacting with the
  /// agent in chat conversations. If not set, default prompt will be used.
  final pulumi.Input<String?>? textPrompt,

  /// Optional. Defines the prompt used for the system instructions when interacting with the
  /// agent in voice conversations. If not set, default prompt will be used.
  final pulumi.Input<String?>? voicePrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'textPrompt': ?textPrompt,
      'voicePrompt': ?voicePrompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      textPrompt: pulumi.decodeOptionalInput(
        map['textPrompt'],
        pulumi.decodeString,
      ),
      voicePrompt: pulumi.decodeOptionalInput(
        map['voicePrompt'],
        pulumi.decodeString,
      ),
    );
  }
}
