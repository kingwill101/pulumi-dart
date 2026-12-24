// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerMinimumLoadBalancerCapacity({
  /// The number of capacity units.
  required final pulumi.Input<int> capacityUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacityUnits': capacityUnits};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityUnits: pulumi.decodeInput(map['capacityUnits'], pulumi.decodeInt),
    );
  }
}
