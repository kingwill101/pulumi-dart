// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Sku
class const AccountSku({
  /// Gets or sets the sku capacity.
  final pulumi.Input<int?>? capacity,

  /// Gets or sets the sku name.
  final pulumi.Input<dynamic>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
    );
  }
}
