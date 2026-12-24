// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'info_type_transformation_response.dart';

class const TextConfigResponse({
  /// Transformations to apply to the detected data, overridden by `exclude_info_types`.
  required final pulumi.Input<List<InfoTypeTransformationResponse>>
  additionalTransformations,

  /// InfoTypes to skip transforming, overriding `additional_transformations`.
  required final pulumi.Input<List<String>> excludeInfoTypes,

  /// The transformations to apply to the detected data. Deprecated. Use `additional_transformations` instead.
  required final pulumi.Input<List<InfoTypeTransformationResponse>>
  transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalTransformations':
          pulumi.Input.mapInputValue<
            List<InfoTypeTransformationResponse>,
            List<Map<String, dynamic>>
          >(
            additionalTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': excludeInfoTypes,
      'transformations':
          pulumi.Input.mapInputValue<
            List<InfoTypeTransformationResponse>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalTransformations: pulumi.decodeInput(
        map['additionalTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          InfoTypeTransformationResponse.fromMap,
        ),
      ),
      excludeInfoTypes: pulumi.decodeInput(
        map['excludeInfoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformations_: pulumi.decodeInput(
        map['transformations'],
        (value) => pulumi.decodeObjectList(
          value,
          InfoTypeTransformationResponse.fromMap,
        ),
      ),
    );
  }
}
