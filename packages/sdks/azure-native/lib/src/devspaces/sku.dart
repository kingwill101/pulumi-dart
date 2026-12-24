// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing SKU for Azure Dev Spaces Controller.
class const Sku({
  /// The name of the SKU for Azure Dev Spaces Controller.
  required final pulumi.Input<dynamic> name,

  /// The tier of the SKU for Azure Dev Spaces Controller.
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
