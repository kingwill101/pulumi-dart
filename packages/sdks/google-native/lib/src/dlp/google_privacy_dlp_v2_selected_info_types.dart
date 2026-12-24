// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_info_type.dart';

/// Apply transformation to the selected info_types.
class const GooglePrivacyDlpV2SelectedInfoTypes({
  /// InfoTypes to apply the transformation to. Required. Provided InfoType must be unique within the ImageTransformations message.
  required final pulumi.Input<List<GooglePrivacyDlpV2InfoType>> infoTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoTypes':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InfoType>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2InfoType.fromMap),
      ),
    );
  }
}
