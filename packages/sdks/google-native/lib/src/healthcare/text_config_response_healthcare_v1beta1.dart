// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'info_type_transformation_response_healthcare_v1beta1.dart';

/// Configures how to transform sensitive text `InfoTypes`.
class const TextConfigResponseHealthcareV1beta1({
  /// Additional transformations to apply to the detected data, overriding `profile`.
  required final pulumi.Input<
    List<InfoTypeTransformationResponseHealthcareV1beta1>
  >
  additionalTransformations,

  /// InfoTypes to skip transforming, overriding `profile`.
  required final pulumi.Input<List<String>> excludeInfoTypes,

  /// Base profile type for text transformation.
  required final pulumi.Input<String> profileType,

  /// The transformations to apply to the detected data. Deprecated. Use `additional_transformations` instead.
  required final pulumi.Input<
    List<InfoTypeTransformationResponseHealthcareV1beta1>
  >
  transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalTransformations':
          pulumi.Input.mapInputValue<
            List<InfoTypeTransformationResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            additionalTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformationResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': excludeInfoTypes,
      'profileType': profileType,
      'transformations':
          pulumi.Input.mapInputValue<
            List<InfoTypeTransformationResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformationResponseHealthcareV1beta1,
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
          InfoTypeTransformationResponseHealthcareV1beta1.fromMap,
        ),
      ),
      excludeInfoTypes: pulumi.decodeInput(
        map['excludeInfoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      profileType: pulumi.decodeInput(map['profileType'], pulumi.decodeString),
      transformations_: pulumi.decodeInput(
        map['transformations'],
        (value) => pulumi.decodeObjectList(
          value,
          InfoTypeTransformationResponseHealthcareV1beta1.fromMap,
        ),
      ),
    );
  }
}
