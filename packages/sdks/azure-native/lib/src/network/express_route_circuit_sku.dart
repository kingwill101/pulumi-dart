// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains SKU in an ExpressRouteCircuit.
class const ExpressRouteCircuitSku({
  /// The family of the SKU.
  final pulumi.Input<dynamic>? family,

  /// The name of the SKU.
  final pulumi.Input<String?>? name,

  /// The tier of the SKU.
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'family': ?family, 'name': ?name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeOptionalInput(map['family'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
