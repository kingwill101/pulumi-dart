import 'package:pulumi/pulumi.dart' as pulumi;

/// ExpressRoute circuit peering identifier.
class const ExpressRouteCircuitPeeringIdResponse({
  /// The ID of the ExpressRoute circuit peering.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
