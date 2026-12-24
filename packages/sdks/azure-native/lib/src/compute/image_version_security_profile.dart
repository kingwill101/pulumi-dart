// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_image_version_uefi_settings.dart';

/// The security profile of a gallery image version
class const ImageVersionSecurityProfile({
  /// Contains UEFI settings for the image version.
  final pulumi.Input<GalleryImageVersionUefiSettings?>? uefiSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageVersionUefiSettings,
            Map<String, dynamic>
          >(uefiSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        GalleryImageVersionUefiSettings.fromMap,
      ),
    );
  }
}
