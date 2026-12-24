// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedHostAvailableCapacityAvailableInstanceCapacity({
  /// The number of instances that can be launched onto the Dedicated Host based on the host's available capacity.
  required final pulumi.Input<int> availableCapacity,

  /// The instance type of the running instance.
  required final pulumi.Input<String> instanceType,

  /// The total number of instances that can be launched onto the Dedicated Host if there are no instances running on it.
  required final pulumi.Input<int> totalCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableCapacity': availableCapacity,
      'instanceType': instanceType,
      'totalCapacity': totalCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableCapacity: pulumi.decodeInput(
        map['availableCapacity'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      totalCapacity: pulumi.decodeInput(map['totalCapacity'], pulumi.decodeInt),
    );
  }
}
