// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_image_transformations_transform_redaction_color.dart';
import 'prevention_deidentify_template_deidentify_config_image_transformations_transform_selected_info_types.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransform({
  /// Apply transformation to all findings not specified in other ImageTransformation's selectedInfoTypes.
  final pulumi.Input<Map<String, dynamic>?>? allInfoTypes,

  /// Apply transformation to all text that doesn't match an infoType.
  final pulumi.Input<Map<String, dynamic>?>? allText,

  /// The color to use when redacting content from an image. If not specified, the default is black.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformRedactionColor?
  >?
  redactionColor,

  /// Apply transformation to the selected infoTypes.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformSelectedInfoTypes?
  >?
  selectedInfoTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInfoTypes': ?allInfoTypes,
      'allText': ?allText,
      'redactionColor':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformRedactionColor,
            Map<String, dynamic>
          >(redactionColor, (value) => value.toMap()),
      'selectedInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformSelectedInfoTypes,
            Map<String, dynamic>
          >(selectedInfoTypes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInfoTypes: pulumi.decodeOptionalInput(
        map['allInfoTypes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      allText: pulumi.decodeOptionalInput(
        map['allText'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      redactionColor: pulumi.decodeOptionalObjectInput(
        map['redactionColor'],
        PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformRedactionColor
            .fromMap,
      ),
      selectedInfoTypes: pulumi.decodeOptionalObjectInput(
        map['selectedInfoTypes'],
        PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformSelectedInfoTypes
            .fromMap,
      ),
    );
  }
}
