// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API Management gateway resource SKU properties.
class const ApiManagementGatewaySkuPropertiesResponse({
  /// Capacity of the SKU (number of deployed units of the SKU)
  final pulumi.Input<int?>? capacity,

  /// Name of the Sku.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
