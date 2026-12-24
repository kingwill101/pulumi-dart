// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API Management service resource SKU properties.
class const ApiManagementServiceSkuPropertiesResponse({
  /// Capacity of the SKU (number of deployed units of the SKU). For Consumption SKU capacity must be specified as 0.
  required final pulumi.Input<int> capacity,

  /// Name of the Sku.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': capacity, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
