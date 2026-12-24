// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The reference information for an Azure Marketplace image.
class const GalleryImageReferenceResponse({
  /// The offer of the gallery image.
  final pulumi.Input<String?>? offer,

  /// The OS type of the gallery image.
  final pulumi.Input<String?>? osType,

  /// The publisher of the gallery image.
  final pulumi.Input<String?>? publisher,

  /// The SKU of the gallery image.
  final pulumi.Input<String?>? sku,

  /// The version of the gallery image.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offer': ?offer,
      'osType': ?osType,
      'publisher': ?publisher,
      'sku': ?sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
