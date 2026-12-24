// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'info_type_transformation_healthcare_v1beta1.dart';
import 'text_config_profile_type.dart';

/// Configures how to transform sensitive text `InfoTypes`.
class const TextConfigHealthcareV1beta1({
  /// Additional transformations to apply to the detected data, overriding `profile`.
  final pulumi.Input<List<InfoTypeTransformationHealthcareV1beta1>?>?
  additionalTransformations,

  /// InfoTypes to skip transforming, overriding `profile`.
  final pulumi.Input<List<String>?>? excludeInfoTypes,

  /// Base profile type for text transformation.
  final pulumi.Input<TextConfigProfileType?>? profileType,

  /// The transformations to apply to the detected data. Deprecated. Use `additional_transformations` instead.
  final pulumi.Input<List<InfoTypeTransformationHealthcareV1beta1>?>?
  transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<InfoTypeTransformationHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            additionalTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformationHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': ?excludeInfoTypes,
      'profileType':
          ?pulumi.Input.mapOptionalInputValue<TextConfigProfileType, String>(
            profileType,
            (value) => value.wireValue,
          ),
      'transformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<InfoTypeTransformationHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformationHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalTransformations: pulumi.decodeOptionalInput(
        map['additionalTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          InfoTypeTransformationHealthcareV1beta1.fromMap,
        ),
      ),
      excludeInfoTypes: pulumi.decodeOptionalInput(
        map['excludeInfoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      profileType: pulumi.decodeEnumOptionalInput(
        map['profileType'],
        TextConfigProfileType.fromValue,
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) => pulumi.decodeObjectList(
          value,
          InfoTypeTransformationHealthcareV1beta1.fromMap,
        ),
      ),
    );
  }
}
