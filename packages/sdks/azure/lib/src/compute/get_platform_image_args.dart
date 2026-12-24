// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_platform_image_get_platform_image_args_doc}
/// Arguments for getPlatformImage.
/// {@endtemplate}
/// {@macro pulumi_compute_get_platform_image_get_platform_image_args_doc}
class const GetPlatformImageArgs({
  /// Specifies the Location to pull information about this Platform Image from.
  required final pulumi.Input<String> location,

  /// Specifies the Offer associated with the Platform Image.
  required final pulumi.Input<String> offer,

  /// Specifies the Publisher associated with the Platform Image.
  required final pulumi.Input<String> publisher,

  /// Specifies the SKU of the Platform Image.
  required final pulumi.Input<String> sku,

  /// The version of the Platform Image.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'offer': offer,
      'publisher': publisher,
      'sku': sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
