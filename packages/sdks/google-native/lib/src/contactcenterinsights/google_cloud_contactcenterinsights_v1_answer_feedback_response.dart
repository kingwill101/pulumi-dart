// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The feedback that the customer has about a certain answer in the conversation.
class const GoogleCloudContactcenterinsightsV1AnswerFeedbackResponse({
  /// Indicates whether an answer or item was clicked by the human agent.
  required final pulumi.Input<bool> clicked,

  /// The correctness level of an answer.
  required final pulumi.Input<String> correctnessLevel,

  /// Indicates whether an answer or item was displayed to the human agent in the agent desktop UI.
  required final pulumi.Input<bool> displayed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clicked': clicked,
      'correctnessLevel': correctnessLevel,
      'displayed': displayed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clicked: pulumi.decodeInput(map['clicked'], pulumi.decodeBool),
      correctnessLevel: pulumi.decodeInput(
        map['correctnessLevel'],
        pulumi.decodeString,
      ),
      displayed: pulumi.decodeInput(map['displayed'], pulumi.decodeBool),
    );
  }
}
