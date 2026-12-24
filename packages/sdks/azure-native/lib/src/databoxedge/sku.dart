// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU type.
class const Sku({
  /// SKU name.
  final pulumi.Input<dynamic>? name,

  /// The SKU tier. This is based on the SKU name.
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
