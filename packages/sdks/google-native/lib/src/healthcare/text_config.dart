// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'info_type_transformation.dart';

class const TextConfig({
  /// Transformations to apply to the detected data, overridden by `exclude_info_types`.
  final pulumi.Input<List<InfoTypeTransformation>?>? additionalTransformations,

  /// InfoTypes to skip transforming, overriding `additional_transformations`.
  final pulumi.Input<List<String>?>? excludeInfoTypes,

  /// The transformations to apply to the detected data. Deprecated. Use `additional_transformations` instead.
  final pulumi.Input<List<InfoTypeTransformation>?>? transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<InfoTypeTransformation>,
            List<Map<String, dynamic>>
          >(
            additionalTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': ?excludeInfoTypes,
      'transformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<InfoTypeTransformation>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  InfoTypeTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalTransformations: pulumi.decodeOptionalInput(
        map['additionalTransformations'],
        (value) =>
            pulumi.decodeObjectList(value, InfoTypeTransformation.fromMap),
      ),
      excludeInfoTypes: pulumi.decodeOptionalInput(
        map['excludeInfoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) =>
            pulumi.decodeObjectList(value, InfoTypeTransformation.fromMap),
      ),
    );
  }
}
