// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SharedImagePurchasePlan({
  /// The Purchase Plan Name for this Shared Image. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// The Purchase Plan Product for this Gallery Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? product,

  /// The Purchase Plan Publisher for this Gallery Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': ?product,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
