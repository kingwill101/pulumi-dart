// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_image_version_storage_profile_response.dart';

/// Specifies information about the gallery image version that you want to create or update.
class const GalleryImageVersionResponse({
  /// This is the version of the gallery image.
  final pulumi.Input<String?>? name,

  /// This is the storage profile of a Gallery Image Version.
  required final pulumi.Input<GalleryImageVersionStorageProfileResponse>
  storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'storageProfile':
          pulumi.Input.mapInputValue<
            GalleryImageVersionStorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageProfile: pulumi.decodeObjectInput(
        map['storageProfile'],
        GalleryImageVersionStorageProfileResponse.fromMap,
      ),
    );
  }
}
