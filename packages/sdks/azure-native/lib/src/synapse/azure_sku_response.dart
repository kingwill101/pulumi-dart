// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure SKU definition.
class const AzureSkuResponse({
  /// The number of instances of the cluster.
  final pulumi.Input<int?>? capacity,

  /// SKU name.
  required final pulumi.Input<String> name,

  /// SKU size.
  required final pulumi.Input<String> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': name, 'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
    );
  }
}
