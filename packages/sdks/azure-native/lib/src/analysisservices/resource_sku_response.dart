// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the SKU name and Azure pricing tier for Analysis Services resource.
class ResourceSkuResponse {
  /// The number of instances in the read only query pool.
  final pulumi.Input<int?>? capacity;

  /// Name of the SKU level.
  final pulumi.Input<String> name;

  /// The name of the Azure pricing tier to which the SKU applies.
  final pulumi.Input<String?>? tier;

  /// Creates a new [ResourceSkuResponse].
  /// [capacity] The number of instances in the read only query pool.
  /// [name] Name of the SKU level.
  /// [tier] The name of the Azure pricing tier to which the SKU applies.
  new({pulumi.Input<int?>? capacity, required this.name, this.tier})
    : capacity = capacity ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'name': name,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
