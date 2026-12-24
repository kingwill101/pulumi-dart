// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_image_transformations.dart';
import 'prevention_deidentify_template_deidentify_config_info_type_transformations.dart';
import 'prevention_deidentify_template_deidentify_config_record_transformations.dart';
import 'prevention_deidentify_template_deidentify_config_transformation_error_handling.dart';

class const PreventionDeidentifyTemplateDeidentifyConfig({
  /// Treat the dataset as an image and redact.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigImageTransformations?
  >?
  imageTransformations,

  /// Treat the dataset as free-form text and apply the same free text transformation everywhere
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformations?
  >?
  infoTypeTransformations,

  /// Treat the dataset as structured. Transformations can be applied to specific locations within structured datasets, such as transforming a column within a table.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigRecordTransformations?
  >?
  recordTransformations,

  /// Mode for handling transformation errors. If left unspecified, the default mode is TransformationErrorHandling.ThrowError.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigTransformationErrorHandling?
  >?
  transformationErrorHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigImageTransformations,
            Map<String, dynamic>
          >(imageTransformations, (value) => value.toMap()),
      'infoTypeTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformations,
            Map<String, dynamic>
          >(infoTypeTransformations, (value) => value.toMap()),
      'recordTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigRecordTransformations,
            Map<String, dynamic>
          >(recordTransformations, (value) => value.toMap()),
      'transformationErrorHandling':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigTransformationErrorHandling,
            Map<String, dynamic>
          >(transformationErrorHandling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTransformations: pulumi.decodeOptionalObjectInput(
        map['imageTransformations'],
        PreventionDeidentifyTemplateDeidentifyConfigImageTransformations
            .fromMap,
      ),
      infoTypeTransformations: pulumi.decodeOptionalObjectInput(
        map['infoTypeTransformations'],
        PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformations
            .fromMap,
      ),
      recordTransformations: pulumi.decodeOptionalObjectInput(
        map['recordTransformations'],
        PreventionDeidentifyTemplateDeidentifyConfigRecordTransformations
            .fromMap,
      ),
      transformationErrorHandling: pulumi.decodeOptionalObjectInput(
        map['transformationErrorHandling'],
        PreventionDeidentifyTemplateDeidentifyConfigTransformationErrorHandling
            .fromMap,
      ),
    );
  }
}
