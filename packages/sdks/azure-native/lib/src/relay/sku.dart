// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of the namespace.
class const Sku({
  /// Name of this SKU.
  required final pulumi.Input<dynamic> name,

  /// The tier of this SKU.
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], (value) => value),
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
