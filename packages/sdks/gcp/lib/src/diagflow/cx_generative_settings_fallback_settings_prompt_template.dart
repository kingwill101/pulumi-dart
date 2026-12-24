// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxGenerativeSettingsFallbackSettingsPromptTemplate({
  /// Prompt name.
  final pulumi.Input<String?>? displayName,

  /// If the flag is true, the prompt is frozen and cannot be modified by users.
  final pulumi.Input<bool?>? frozen,

  /// Prompt text that is sent to a LLM on no-match default, placeholders are filled downstream. For example: "Here is a conversation $conversation, a response is: "
  final pulumi.Input<String?>? promptText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'frozen': ?frozen,
      'promptText': ?promptText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      frozen: pulumi.decodeOptionalInput(map['frozen'], pulumi.decodeBool),
      promptText: pulumi.decodeOptionalInput(
        map['promptText'],
        pulumi.decodeString,
      ),
    );
  }
}
