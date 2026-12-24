// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSharedImagePurchasePlan({
  /// The name of the Shared Image.
  required final pulumi.Input<String> name,

  /// (Optional) The Purchase Plan Product for this Gallery Image.
  required final pulumi.Input<String> product,

  /// (Optional) The Purchase Plan Publisher for this Gallery Image.
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'publisher': publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
