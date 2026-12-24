// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is the gallery image definition identifier.
class const GalleryImageIdentifierResponse({
  /// The name of the gallery image definition offer.
  required final pulumi.Input<String> offer,

  /// The name of the gallery image definition publisher.
  required final pulumi.Input<String> publisher,

  /// The name of the gallery image definition SKU.
  required final pulumi.Input<String> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offer': offer,
      'publisher': publisher,
      'sku': sku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
    );
  }
}
