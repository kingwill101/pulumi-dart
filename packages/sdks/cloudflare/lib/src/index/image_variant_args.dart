// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_variant_options.dart';

/// {@template pulumi_index_image_variant_image_variant_args_doc}
/// The set of arguments for ImageVariant.
/// {@endtemplate}
/// {@macro pulumi_index_image_variant_image_variant_args_doc}
class const ImageVariantArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The ID of this resource.
  required final pulumi.Input<String> imageVariantId,

  /// Indicates whether the variant can access an image without a signature, regardless of image access control.
  final pulumi.Input<bool?>? neverRequireSignedUrls,

  /// Allows you to define image resizing sizes for different use cases.
  required final pulumi.Input<ImageVariantOptions> options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'imageVariantId': imageVariantId,
      'neverRequireSignedUrls': ?neverRequireSignedUrls,
      'options':
          pulumi.Input.mapInputValue<ImageVariantOptions, Map<String, dynamic>>(
            options,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      imageVariantId: pulumi.decodeInput(
        map['imageVariantId'],
        pulumi.decodeString,
      ),
      neverRequireSignedUrls: pulumi.decodeOptionalInput(
        map['neverRequireSignedUrls'],
        pulumi.decodeBool,
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        ImageVariantOptions.fromMap,
      ),
    );
  }
}
