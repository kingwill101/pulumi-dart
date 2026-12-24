// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QaQuestionPredefinedQuestionConfig({
  /// The type of the predefined question.
  /// Possible values:
  /// CONVERSATION_OUTCOME
  /// CONVERSATION_OUTCOME_ESCALATION_INITIATOR_ROLE
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
