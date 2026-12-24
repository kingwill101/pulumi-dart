// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_image_transformation_response.dart';

/// A type of transformation that is applied over images.
class const GooglePrivacyDlpV2ImageTransformationsResponse({
  required final pulumi.Input<
    List<GooglePrivacyDlpV2ImageTransformationResponse>
  >
  transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transforms':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ImageTransformationResponse>,
            List<Map<String, dynamic>>
          >(
            transforms,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ImageTransformationResponse,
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
          GooglePrivacyDlpV2ImageTransformationResponse.fromMap,
        ),
      ),
    );
  }
}
