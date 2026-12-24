// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_request_rubric_rubric_content.dart';

class const AiEvaluationItemEvaluationRequestRubricRubric({
  /// The actual testable criteria for the rubric.
  /// Structure is documented below.
  required final pulumi.Input<
    AiEvaluationItemEvaluationRequestRubricRubricContent
  >
  content,

  /// The relative importance of this rubric.
  /// Possible values are: `HIGH`, `MEDIUM`, `LOW`.
  final pulumi.Input<String?>? importance,

  /// Unique identifier for the rubric.
  final pulumi.Input<String?>? rubricId,

  /// A type designator for the rubric, e.g. `SUMMARIZATION_QUALITY`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          pulumi.Input.mapInputValue<
            AiEvaluationItemEvaluationRequestRubricRubricContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'importance': ?importance,
      'rubricId': ?rubricId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeObjectInput(
        map['content'],
        AiEvaluationItemEvaluationRequestRubricRubricContent.fromMap,
      ),
      importance: pulumi.decodeOptionalInput(
        map['importance'],
        pulumi.decodeString,
      ),
      rubricId: pulumi.decodeOptionalInput(
        map['rubricId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
