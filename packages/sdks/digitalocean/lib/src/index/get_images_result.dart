// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_filter.dart';
import 'get_images_image.dart';
import 'get_images_sort.dart';

/// Result data returned by getImages.
class const GetImagesResult({
  final List<GetImagesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A set of images satisfying any `filter` and `sort` criteria. Each image has the following attributes:
  final List<GetImagesImage>? images,
  final List<GetImagesSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'images': ?switch (images) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesImage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetImagesFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      images: pulumi.decodeOptional(
        map['images'],
        (value) => pulumi.decodeObjectList(value, GetImagesImage.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetImagesSort.fromMap),
      ),
    );
  }
}
