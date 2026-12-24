// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntentFollowUpPromptRejectionStatementMessage({
  /// The text of the message. Must be less than or equal to 1000 characters in length.
  required final pulumi.Input<String> content,

  /// The content type of the message string.
  required final pulumi.Input<String> contentType,

  /// Identifies the message group that the message belongs to. When a group
  /// is assigned to a message, Amazon Lex returns one message from each group in the response. Must be a number between 1 and 5 (inclusive).
  final pulumi.Input<int?>? groupNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'contentType': contentType,
      'groupNumber': ?groupNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      groupNumber: pulumi.decodeOptionalInput(
        map['groupNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
