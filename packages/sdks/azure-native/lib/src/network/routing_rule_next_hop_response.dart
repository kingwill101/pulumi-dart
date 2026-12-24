// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Next hop.
class const RoutingRuleNextHopResponse({
  /// Next hop address. Only required if the next hop type is VirtualAppliance.
  final pulumi.Input<String?>? nextHopAddress,

  /// Next hop type.
  required final pulumi.Input<String> nextHopType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextHopAddress': ?nextHopAddress,
      'nextHopType': nextHopType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextHopAddress: pulumi.decodeOptionalInput(
        map['nextHopAddress'],
        pulumi.decodeString,
      ),
      nextHopType: pulumi.decodeInput(map['nextHopType'], pulumi.decodeString),
    );
  }
}
