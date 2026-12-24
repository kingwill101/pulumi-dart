// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_image_transformations_transform.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigImageTransformations({
  /// For determination of how redaction of images should occur.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransform
    >
  >
  transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transforms':
          pulumi.Input.mapInputValue<
            List<
              PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransform
            >,
            List<Map<String, dynamic>>
          >(
            transforms,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransform,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transforms: pulumi.decodeInput(
        map['transforms'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransform
              .fromMap,
        ),
      ),
    );
  }
}
