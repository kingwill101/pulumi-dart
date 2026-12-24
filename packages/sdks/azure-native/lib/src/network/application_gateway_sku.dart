// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of an application gateway.
class const ApplicationGatewaySku({
  /// Capacity (instance count) of an application gateway.
  final pulumi.Input<int?>? capacity,

  /// Family of an application gateway SKU.
  final pulumi.Input<dynamic>? family,

  /// Name of an application gateway SKU.
  final pulumi.Input<dynamic>? name,

  /// Tier of an application gateway.
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'family': ?family,
      'name': ?name,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptionalInput(map['family'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
