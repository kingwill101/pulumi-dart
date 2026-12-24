// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_info_type_response.dart';
import 'google_privacy_dlp_v2_primitive_transformation_response.dart';

/// A transformation to apply to text that is identified as a specific info_type.
class const GooglePrivacyDlpV2InfoTypeTransformationResponse({
  /// InfoTypes to apply the transformation to. An empty list will cause this transformation to apply to all findings that correspond to infoTypes that were requested in `InspectConfig`.
  required final pulumi.Input<List<GooglePrivacyDlpV2InfoTypeResponse>>
  infoTypes,

  /// Primitive transformation to apply to the infoType.
  required final pulumi.Input<GooglePrivacyDlpV2PrimitiveTransformationResponse>
  primitiveTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoTypes':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InfoTypeResponse>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InfoTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primitiveTransformation':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PrimitiveTransformationResponse,
            Map<String, dynamic>
          >(primitiveTransformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2InfoTypeResponse.fromMap,
        ),
      ),
      primitiveTransformation: pulumi.decodeObjectInput(
        map['primitiveTransformation'],
        GooglePrivacyDlpV2PrimitiveTransformationResponse.fromMap,
      ),
    );
  }
}
