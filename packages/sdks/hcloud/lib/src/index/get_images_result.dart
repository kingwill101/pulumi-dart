// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image.dart';

/// Result data returned by getImages.
class const GetImagesResult({
  /// The ID of this resource.
  final String? id,
  final List<GetImagesImage>? images,

  /// Include deprecated images.
  final bool? includeDeprecated,

  /// Sort results by created date.
  final bool? mostRecent,

  /// Filter results by architecture, for example `x86` or `arm`.
  final List<String>? withArchitectures,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector,

  /// Filter results by statuses, for example `creating` or `available`.
  final List<String>? withStatuses,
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
      'includeDeprecated': ?includeDeprecated,
      'mostRecent': ?mostRecent,
      'withArchitectures': ?withArchitectures,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      images: pulumi.decodeOptional(
        map['images'],
        (value) => pulumi.decodeObjectList(value, GetImagesImage.fromMap),
      ),
      includeDeprecated: pulumi.decodeOptional(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      withArchitectures: pulumi.decodeOptional(
        map['withArchitectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptional(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
