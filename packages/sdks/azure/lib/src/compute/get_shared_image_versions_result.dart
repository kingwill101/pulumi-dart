// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_shared_image_versions_image.dart';

/// Result data returned by getSharedImageVersions.
class const GetSharedImageVersionsResult({
  final String? galleryName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? imageName,

  /// An `images` block as defined below:
  final List<GetSharedImageVersionsImage>? images,
  final String? resourceGroupName,
  final Map<String, String>? tagsFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': ?galleryName,
      'id': ?id,
      'imageName': ?imageName,
      'images': ?switch (images) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSharedImageVersionsImage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'tagsFilter': ?tagsFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeOptional(
        map['galleryName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageName: pulumi.decodeOptional(map['imageName'], pulumi.decodeString),
      images: pulumi.decodeOptional(
        map['images'],
        (value) =>
            pulumi.decodeObjectList(value, GetSharedImageVersionsImage.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tagsFilter: pulumi.decodeOptional(
        map['tagsFilter'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
