// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_record_transformations_record_suppression_condition.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppression({
  /// A condition that when it evaluates to true will result in the record being evaluated to be suppressed from the transformed content.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionCondition?
  >?
  condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppressionCondition
            .fromMap,
      ),
    );
  }
}
