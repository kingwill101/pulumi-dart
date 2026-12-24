// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText({
  /// The localized content of this question
  required final pulumi.Input<String> content,

  /// The language code of this question content
  required final pulumi.Input<String> languageCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'languageCode': languageCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
    );
  }
}
