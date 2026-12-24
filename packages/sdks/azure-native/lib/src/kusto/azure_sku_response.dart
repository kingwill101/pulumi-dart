// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure SKU definition.
class const AzureSkuResponse({
  /// The number of instances of the cluster.
  final pulumi.Input<int?>? capacity,

  /// SKU name.
  required final pulumi.Input<String> name,

  /// SKU tier.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': name, 'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
