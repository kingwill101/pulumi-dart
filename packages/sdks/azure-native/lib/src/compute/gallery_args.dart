// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_identity.dart';
import 'sharing_profile.dart';
import 'soft_delete_policy.dart';

/// {@template pulumi_compute_gallery_args_doc}
/// The set of arguments for Gallery.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_args_doc}
class const GalleryArgs({
  /// The description of this Shared Image Gallery resource. This property is updatable.
  final pulumi.Input<String?>? description,

  /// The name of the Shared Image Gallery.
  final pulumi.Input<String?>? galleryName,

  /// The identity of the gallery, if configured.
  final pulumi.Input<GalleryIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Profile for gallery sharing to subscription or tenant
  final pulumi.Input<SharingProfile?>? sharingProfile,

  /// Contains information about the soft deletion policy of the gallery.
  final pulumi.Input<SoftDeletePolicy?>? softDeletePolicy,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'galleryName': ?galleryName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sharingProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SharingProfile,
            Map<String, dynamic>
          >(sharingProfile, (value) => value.toMap()),
      'softDeletePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SoftDeletePolicy,
            Map<String, dynamic>
          >(softDeletePolicy, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeOptionalInput(
        map['galleryName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        GalleryIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharingProfile: pulumi.decodeOptionalObjectInput(
        map['sharingProfile'],
        SharingProfile.fromMap,
      ),
      softDeletePolicy: pulumi.decodeOptionalObjectInput(
        map['softDeletePolicy'],
        SoftDeletePolicy.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
