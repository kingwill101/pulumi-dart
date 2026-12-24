// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_info_type_transformations_transformation.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformations({
  /// Transformation for each infoType. Cannot specify more than one for a given infoType.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformationsTransformation
    >
  >
  transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transformations':
          pulumi.Input.mapInputValue<
            List<
              PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformationsTransformation
            >,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformationsTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transformations_: pulumi.decodeInput(
        map['transformations'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDeidentifyTemplateDeidentifyConfigInfoTypeTransformationsTransformation
              .fromMap,
        ),
      ),
    );
  }
}
