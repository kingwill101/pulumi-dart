// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image.dart';

/// Result data returned by getImages.
class const GetImagesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `images` blocks as defined below:
  final List<GetImagesImage>? images,
  final String? resourceGroupName,
  final Map<String, String>? tagsFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'images': ?switch (images) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesImage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
      'tagsFilter': ?tagsFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      images: pulumi.decodeOptional(
        map['images'],
        (value) => pulumi.decodeObjectList(value, GetImagesImage.fromMap),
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
