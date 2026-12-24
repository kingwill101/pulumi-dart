// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_image_version_publishing_profile.dart';
import 'gallery_image_version_safety_profile.dart';
import 'gallery_image_version_storage_profile.dart';
import 'image_version_security_profile.dart';

/// {@template pulumi_compute_gallery_image_version_args_doc}
/// The set of arguments for GalleryImageVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_image_version_args_doc}
class const GalleryImageVersionArgs({
  /// The name of the gallery image definition to be retrieved.
  required final pulumi.Input<String> galleryImageName,

  /// The name of the gallery image version to be retrieved.
  final pulumi.Input<String?>? galleryImageVersionName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The publishing profile of a gallery image Version.
  final pulumi.Input<GalleryImageVersionPublishingProfile?>? publishingProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Indicates if this is a soft-delete resource restoration request.
  final pulumi.Input<bool?>? restore,

  /// This is the safety profile of the Gallery Image Version.
  final pulumi.Input<GalleryImageVersionSafetyProfile?>? safetyProfile,

  /// The security profile of a gallery image version
  final pulumi.Input<ImageVersionSecurityProfile?>? securityProfile,

  /// This is the storage profile of a Gallery Image Version.
  required final pulumi.Input<GalleryImageVersionStorageProfile> storageProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryImageName': galleryImageName,
      'galleryImageVersionName': ?galleryImageVersionName,
      'galleryName': galleryName,
      'location': ?location,
      'publishingProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageVersionPublishingProfile,
            Map<String, dynamic>
          >(publishingProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'restore': ?restore,
      'safetyProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageVersionSafetyProfile,
            Map<String, dynamic>
          >(safetyProfile, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ImageVersionSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          pulumi.Input.mapInputValue<
            GalleryImageVersionStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryImageName: pulumi.decodeInput(
        map['galleryImageName'],
        pulumi.decodeString,
      ),
      galleryImageVersionName: pulumi.decodeOptionalInput(
        map['galleryImageVersionName'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publishingProfile: pulumi.decodeOptionalObjectInput(
        map['publishingProfile'],
        GalleryImageVersionPublishingProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restore: pulumi.decodeOptionalInput(map['restore'], pulumi.decodeBool),
      safetyProfile: pulumi.decodeOptionalObjectInput(
        map['safetyProfile'],
        GalleryImageVersionSafetyProfile.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        ImageVersionSecurityProfile.fromMap,
      ),
      storageProfile: pulumi.decodeObjectInput(
        map['storageProfile'],
        GalleryImageVersionStorageProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
