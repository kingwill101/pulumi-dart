// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_variant_variant.dart';

/// Result data returned by getImageVariant.
class const GetImageVariantResult({
  /// Account identifier tag.
  final String? accountId,

  /// The ID of this resource.
  final String? id,
  final GetImageVariantVariant? variant,
  final String? variantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'variant': ?variant?.toMap(),
      'variantId': ?variantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      variant: pulumi.decodeNullableObject(
        map['variant'],
        GetImageVariantVariant.fromMap,
      ),
      variantId: pulumi.decodeOptional(map['variantId'], pulumi.decodeString),
    );
  }
}
