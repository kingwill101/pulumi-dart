// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_variant_options.dart';

/// Input properties used for looking up and filtering ImageVariant resources.
class const ImageVariantState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The ID of this resource.
  final pulumi.Input<String?>? imageVariantId,

  /// Indicates whether the variant can access an image without a signature, regardless of image access control.
  final pulumi.Input<bool?>? neverRequireSignedUrls,

  /// Allows you to define image resizing sizes for different use cases.
  final pulumi.Input<ImageVariantOptions?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'imageVariantId': ?imageVariantId,
      'neverRequireSignedUrls': ?neverRequireSignedUrls,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            ImageVariantOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      imageVariantId: pulumi.decodeOptionalInput(
        map['imageVariantId'],
        pulumi.decodeString,
      ),
      neverRequireSignedUrls: pulumi.decodeOptionalInput(
        map['neverRequireSignedUrls'],
        pulumi.decodeBool,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        ImageVariantOptions.fromMap,
      ),
    );
  }
}
