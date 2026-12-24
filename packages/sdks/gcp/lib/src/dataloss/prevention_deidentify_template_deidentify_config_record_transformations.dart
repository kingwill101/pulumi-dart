// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_record_transformations_field_transformation.dart';
import 'prevention_deidentify_template_deidentify_config_record_transformations_record_suppression.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformations({
  /// Transform the record by applying various field transformations.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformation
    >?
  >?
  fieldTransformations,

  /// Configuration defining which records get suppressed entirely. Records that match any suppression rule are omitted from the output.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppression
    >?
  >?
  recordSuppressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformation
            >,
            List<Map<String, dynamic>>
          >(
            fieldTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordSuppressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppression
            >,
            List<Map<String, dynamic>>
          >(
            recordSuppressions,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldTransformations: pulumi.decodeOptionalInput(
        map['fieldTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformation
              .fromMap,
        ),
      ),
      recordSuppressions: pulumi.decodeOptionalInput(
        map['recordSuppressions'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsRecordSuppression
              .fromMap,
        ),
      ),
    );
  }
}
