// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image.dart';

/// Result data returned by getImages.
class const GetImagesResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetImagesImage>? images,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'images': ?switch (images) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesImage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      images: pulumi.decodeOptional(
        map['images'],
        (value) => pulumi.decodeObjectList(value, GetImagesImage.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
