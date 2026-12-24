// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSharedImageIdentifier({
  /// The Offer Name for this Shared Image.
  required final pulumi.Input<String> offer,

  /// (Optional) The Purchase Plan Publisher for this Gallery Image.
  required final pulumi.Input<String> publisher,

  /// The Name of the SKU for this Gallery Image.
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
