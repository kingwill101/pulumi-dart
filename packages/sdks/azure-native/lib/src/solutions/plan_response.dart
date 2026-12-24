// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plan for the managed application.
class const PlanResponse({
  /// The plan name.
  required final pulumi.Input<String> name,

  /// The product code.
  required final pulumi.Input<String> product,

  /// The promotion code.
  final pulumi.Input<String?>? promotionCode,

  /// The publisher ID.
  required final pulumi.Input<String> publisher,

  /// The plan's version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'promotionCode': ?promotionCode,
      'publisher': publisher,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
