// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plan for the resource.
class const PlanResponse({
  /// The plan ID.
  final pulumi.Input<String?>? name,

  /// The offer ID.
  final pulumi.Input<String?>? product,

  /// The promotion code.
  final pulumi.Input<String?>? promotionCode,

  /// The publisher ID.
  final pulumi.Input<String?>? publisher,

  /// The plan's version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'product': ?product,
      'promotionCode': ?promotionCode,
      'publisher': ?publisher,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
