// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku of Azure Spring Apps
class SkuResponse {
  /// Current capacity of the target resource
  final pulumi.Input<int?>? capacity;

  /// Name of the Sku
  final pulumi.Input<String?>? name;

  /// Tier of the Sku
  final pulumi.Input<String?>? tier;

  /// Creates a new [SkuResponse].
  /// [capacity] Current capacity of the target resource
  /// [name] Name of the Sku
  /// [tier] Tier of the Sku
  new({this.capacity, pulumi.Input<String?>? name, pulumi.Input<String?>? tier})
    : name = name ?? pulumi.Input.fromValue('S0'),
      tier = tier ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'name': ?name,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
