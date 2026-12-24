// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_image_variant_get_image_variant_args_doc}
/// Arguments for getImageVariant.
/// {@endtemplate}
/// {@macro pulumi_index_get_image_variant_get_image_variant_args_doc}
class const GetImageVariantArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> variantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'variantId': variantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      variantId: pulumi.decodeInput(map['variantId'], pulumi.decodeString),
    );
  }
}
