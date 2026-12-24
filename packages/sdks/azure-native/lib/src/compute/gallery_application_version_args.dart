// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_version_publishing_profile.dart';
import 'gallery_application_version_safety_profile.dart';

/// {@template pulumi_compute_gallery_application_version_args_doc}
/// The set of arguments for GalleryApplicationVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_application_version_args_doc}
class const GalleryApplicationVersionArgs({
  /// The name of the gallery Application Definition to be retrieved.
  required final pulumi.Input<String> galleryApplicationName,

  /// The name of the gallery Application Version to be retrieved.
  final pulumi.Input<String?>? galleryApplicationVersionName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The publishing profile of a gallery image version.
  required final pulumi.Input<GalleryApplicationVersionPublishingProfile>
  publishingProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The safety profile of the Gallery Application Version.
  final pulumi.Input<GalleryApplicationVersionSafetyProfile?>? safetyProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryApplicationName': galleryApplicationName,
      'galleryApplicationVersionName': ?galleryApplicationVersionName,
      'galleryName': galleryName,
      'location': ?location,
      'publishingProfile':
          pulumi.Input.mapInputValue<
            GalleryApplicationVersionPublishingProfile,
            Map<String, dynamic>
          >(publishingProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'safetyProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryApplicationVersionSafetyProfile,
            Map<String, dynamic>
          >(safetyProfile, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryApplicationName: pulumi.decodeInput(
        map['galleryApplicationName'],
        pulumi.decodeString,
      ),
      galleryApplicationVersionName: pulumi.decodeOptionalInput(
        map['galleryApplicationVersionName'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publishingProfile: pulumi.decodeObjectInput(
        map['publishingProfile'],
        GalleryApplicationVersionPublishingProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      safetyProfile: pulumi.decodeOptionalObjectInput(
        map['safetyProfile'],
        GalleryApplicationVersionSafetyProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
