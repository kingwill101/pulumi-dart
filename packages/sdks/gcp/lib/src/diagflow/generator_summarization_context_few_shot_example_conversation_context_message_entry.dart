// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GeneratorSummarizationContextFewShotExampleConversationContextMessageEntry({
  /// Optional. Create time of the message entry.
  final pulumi.Input<String?>? createTime,

  /// Optional. The language of the text.
  final pulumi.Input<String?>? languageCode,

  /// Optional. Participant role of the message.
  /// Possible values are: `HUMAN_AGENT`, `AUTOMATED_AGENT`, `END_USER`.
  final pulumi.Input<String?>? role,

  /// Optional. Transcript content of the message.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'languageCode': ?languageCode,
      'role': ?role,
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
