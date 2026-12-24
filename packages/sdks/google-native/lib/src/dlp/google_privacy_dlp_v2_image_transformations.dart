// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_image_transformation.dart';

/// A type of transformation that is applied over images.
class const GooglePrivacyDlpV2ImageTransformations({
  final pulumi.Input<List<GooglePrivacyDlpV2ImageTransformation>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transforms':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2ImageTransformation>,
            List<Map<String, dynamic>>
          >(
            transforms,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ImageTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ImageTransformation.fromMap,
        ),
      ),
    );
  }
}
