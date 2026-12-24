// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scoping answer.
class const ScopingAnswerResponse({
  /// Question answer value list.
  required final pulumi.Input<List<String>> answers,

  /// Question id.
  required final pulumi.Input<String> questionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'answers': answers, 'questionId': questionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      answers: pulumi.decodeInput(
        map['answers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      questionId: pulumi.decodeInput(map['questionId'], pulumi.decodeString),
    );
  }
}
