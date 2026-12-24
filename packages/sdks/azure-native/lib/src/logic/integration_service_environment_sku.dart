// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The integration service environment sku.
class const IntegrationServiceEnvironmentSku({
  /// The sku capacity.
  final pulumi.Input<int?>? capacity,

  /// The sku name.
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
