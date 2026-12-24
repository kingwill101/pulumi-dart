// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_script_version_publishing_profile.dart';
import 'gallery_script_version_safety_profile.dart';

/// Describes the properties of a gallery script version.
class const GalleryScriptVersionProperties({
  /// The publishing profile of a gallery image version.
  required final pulumi.Input<GalleryScriptVersionPublishingProfile>
  publishingProfile,

  /// The safety profile of the Gallery Script Version.
  final pulumi.Input<GalleryScriptVersionSafetyProfile?>? safetyProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishingProfile':
          pulumi.Input.mapInputValue<
            GalleryScriptVersionPublishingProfile,
            Map<String, dynamic>
          >(publishingProfile, (value) => value.toMap()),
      'safetyProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryScriptVersionSafetyProfile,
            Map<String, dynamic>
          >(safetyProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishingProfile: pulumi.decodeObjectInput(
        map['publishingProfile'],
        GalleryScriptVersionPublishingProfile.fromMap,
      ),
      safetyProfile: pulumi.decodeOptionalObjectInput(
        map['safetyProfile'],
        GalleryScriptVersionSafetyProfile.fromMap,
      ),
    );
  }
}
