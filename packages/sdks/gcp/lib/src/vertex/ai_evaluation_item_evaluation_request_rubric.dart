// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_request_rubric_rubric.dart';

class const AiEvaluationItemEvaluationRequestRubric({
  /// Human-readable name for the group.
  final pulumi.Input<String?>? displayName,

  /// Unique identifier for the group.
  final pulumi.Input<String?>? groupId,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,

  /// Rubrics that are part of this group.
  /// Structure is documented below.
  final pulumi.Input<List<AiEvaluationItemEvaluationRequestRubricRubric>?>?
  rubrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'groupId': ?groupId,
      'name': name,
      'rubrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEvaluationItemEvaluationRequestRubricRubric>,
            List<Map<String, dynamic>>
          >(
            rubrics,
            (value) =>
                pulumi.Input.encodeList<
                  AiEvaluationItemEvaluationRequestRubricRubric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rubrics: pulumi.decodeOptionalInput(
        map['rubrics'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEvaluationItemEvaluationRequestRubricRubric.fromMap,
        ),
      ),
    );
  }
}
