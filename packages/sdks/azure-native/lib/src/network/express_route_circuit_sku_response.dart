// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains SKU in an ExpressRouteCircuit.
class const ExpressRouteCircuitSkuResponse({
  /// The family of the SKU.
  final pulumi.Input<String?>? family,

  /// The name of the SKU.
  final pulumi.Input<String?>? name,

  /// The tier of the SKU.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'family': ?family, 'name': ?name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
