// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_image_version_uefi_settings_response.dart';

/// The security profile of a gallery image version
class const ImageVersionSecurityProfileResponse({
  /// Contains UEFI settings for the image version.
  final pulumi.Input<GalleryImageVersionUefiSettingsResponse?>? uefiSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageVersionUefiSettingsResponse,
            Map<String, dynamic>
          >(uefiSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        GalleryImageVersionUefiSettingsResponse.fromMap,
      ),
    );
  }
}
