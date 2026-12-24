// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_record_transformations_record_suppression_condition_expressions.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionCondition({
  /// An expression, consisting of an operator and conditions.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionConditionExpressions?
  >?
  expressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressions':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionConditionExpressions,
            Map<String, dynamic>
          >(expressions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressions: pulumi.decodeOptionalObjectInput(
        map['expressions'],
        PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionConditionExpressions
            .fromMap,
      ),
    );
  }
}
