// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_info_type_transformation.dart';

/// A type of transformation that will scan unstructured text and apply various `PrimitiveTransformation`s to each finding, where the transformation is applied to only values that were identified as a specific info_type.
class const GooglePrivacyDlpV2InfoTypeTransformations({
  /// Transformation for each infoType. Cannot specify more than one for a given infoType.
  required final pulumi.Input<List<GooglePrivacyDlpV2InfoTypeTransformation>>
  transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transformations':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InfoTypeTransformation>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InfoTypeTransformation,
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
          GooglePrivacyDlpV2InfoTypeTransformation.fromMap,
        ),
      ),
    );
  }
}
