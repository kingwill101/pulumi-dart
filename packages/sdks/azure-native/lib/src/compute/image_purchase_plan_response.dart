// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the gallery image definition purchase plan. This is used by marketplace images.
class const ImagePurchasePlanResponse({
  /// The plan ID.
  final pulumi.Input<String?>? name,

  /// The product ID.
  final pulumi.Input<String?>? product,

  /// The publisher ID.
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'product': ?product,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
