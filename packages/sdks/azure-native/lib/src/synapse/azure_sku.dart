// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure SKU definition.
class const AzureSku({
  /// The number of instances of the cluster.
  final pulumi.Input<int?>? capacity,

  /// SKU name.
  required final pulumi.Input<dynamic> name,

  /// SKU size.
  required final pulumi.Input<dynamic> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': name, 'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], (value) => value),
      size: pulumi.decodeInput(map['size'], (value) => value),
    );
  }
}
