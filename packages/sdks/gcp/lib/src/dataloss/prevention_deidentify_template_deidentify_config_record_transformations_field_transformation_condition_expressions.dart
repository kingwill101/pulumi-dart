// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_record_transformations_field_transformation_condition_expressions_conditions.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationConditionExpressions({
  /// Conditions to apply to the expression.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationConditionExpressionsConditions?
  >?
  conditions,

  /// The operator to apply to the result of conditions. Default and currently only supported value is AND.
  /// Default value is `AND`.
  /// Possible values are: `AND`.
  final pulumi.Input<String?>? logicalOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationConditionExpressionsConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'logicalOperator': ?logicalOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationConditionExpressionsConditions
            .fromMap,
      ),
      logicalOperator: pulumi.decodeOptionalInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
