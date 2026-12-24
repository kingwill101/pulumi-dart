// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a scoping question.
class const ScopingQuestionResponse({
  /// Input type of the question answer.
  required final pulumi.Input<String> inputType,

  /// Option id list.
  required final pulumi.Input<List<String>> optionIds,

  /// Question id.
  required final pulumi.Input<String> questionId,

  /// The rule of the question.
  required final pulumi.Input<List<String>> rules,

  /// The answer value to show the sub questions.
  required final pulumi.Input<String> showSubQuestionsValue,

  /// Superior question id.
  required final pulumi.Input<String> superiorQuestionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputType': inputType,
      'optionIds': optionIds,
      'questionId': questionId,
      'rules': rules,
      'showSubQuestionsValue': showSubQuestionsValue,
      'superiorQuestionId': superiorQuestionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputType: pulumi.decodeInput(map['inputType'], pulumi.decodeString),
      optionIds: pulumi.decodeInput(
        map['optionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      questionId: pulumi.decodeInput(map['questionId'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      showSubQuestionsValue: pulumi.decodeInput(
        map['showSubQuestionsValue'],
        pulumi.decodeString,
      ),
      superiorQuestionId: pulumi.decodeInput(
        map['superiorQuestionId'],
        pulumi.decodeString,
      ),
    );
  }
}
