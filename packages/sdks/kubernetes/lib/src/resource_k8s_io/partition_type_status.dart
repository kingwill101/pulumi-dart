// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PartitionTypeStatus reports allocatability for a single partition type, identified by the value of a grouping attribute.
class const PartitionTypeStatus({
  /// Allocatable is the number of additional devices of this partition type that could still be allocated given current shared-counter consumption.
  required final pulumi.Input<int> allocatable,

  /// Attribute is the fully qualified name of the device attribute whose value groups this entry. It is the PartitionTypeAttribute declared by the devices' own slice, or the default named in the request when their slice declares none.
  required final pulumi.Input<String> attribute,

  /// Total is the number of devices of this partition type in the pool.
  required final pulumi.Input<int> total,

  /// Type is the partition type value (e.g. "Full" or "Half").
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatable': allocatable,
      'attribute': attribute,
      'total': total,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatable: pulumi.decodeInput(map['allocatable'], pulumi.decodeInt),
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
      total: pulumi.decodeInput(map['total'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
