// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_variant_variant_options.dart';

class const GetImageVariantVariant({
  required final pulumi.Input<String> id,

  /// Indicates whether the variant can access an image without a signature, regardless of image access control.
  required final pulumi.Input<bool> neverRequireSignedUrls,

  /// Allows you to define image resizing sizes for different use cases.
  required final pulumi.Input<GetImageVariantVariantOptions> options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'neverRequireSignedUrls': neverRequireSignedUrls,
      'options':
          pulumi.Input.mapInputValue<
            GetImageVariantVariantOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      neverRequireSignedUrls: pulumi.decodeInput(
        map['neverRequireSignedUrls'],
        pulumi.decodeBool,
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        GetImageVariantVariantOptions.fromMap,
      ),
    );
  }
}
