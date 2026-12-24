// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the dedicated host unutilized capacity in terms of a specific VM size.
class const DedicatedHostAllocatableVMResponse({
  /// Maximum number of VMs of size vmSize that can fit in the dedicated host's remaining capacity.
  final pulumi.Input<double?>? count,

  /// VM size in terms of which the unutilized capacity is represented.
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'vmSize': ?vmSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeNumber),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
