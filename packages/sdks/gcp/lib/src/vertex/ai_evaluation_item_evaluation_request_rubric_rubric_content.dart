// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_request_rubric_rubric_content_property.dart';

class const AiEvaluationItemEvaluationRequestRubricRubricContent({
  /// Evaluation criteria based on a specific property.
  /// Structure is documented below.
  final pulumi.Input<
    AiEvaluationItemEvaluationRequestRubricRubricContentProperty?
  >?
  property,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'property':
          ?pulumi.Input.mapOptionalInputValue<
            AiEvaluationItemEvaluationRequestRubricRubricContentProperty,
            Map<String, dynamic>
          >(property, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      property: pulumi.decodeOptionalObjectInput(
        map['property'],
        AiEvaluationItemEvaluationRequestRubricRubricContentProperty.fromMap,
      ),
    );
  }
}
