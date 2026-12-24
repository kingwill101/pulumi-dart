// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The routing policy object used in a RoutingIntent resource.
class const RoutingPolicyResponse({
  /// List of all destinations which this routing policy is applicable to (for example: Internet, PrivateTraffic).
  required final pulumi.Input<List<String>> destinations,

  /// The unique name for the routing policy.
  required final pulumi.Input<String> name,

  /// The next hop resource id on which this routing policy is applicable to.
  required final pulumi.Input<String> nextHop,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'name': name,
      'nextHop': nextHop,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
    );
  }
}
