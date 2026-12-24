// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PartitionTypeStatus reports allocatability for a single partition type, identified by the value of a grouping attribute.
class const PartitionTypeStatusPatch({
  /// Allocatable is the number of additional devices of this partition type that could still be allocated given current shared-counter consumption.
  final pulumi.Input<int?>? allocatable,

  /// Attribute is the fully qualified name of the device attribute whose value groups this entry. It is the PartitionTypeAttribute declared by the devices' own slice, or the default named in the request when their slice declares none.
  final pulumi.Input<String?>? attribute,

  /// Total is the number of devices of this partition type in the pool.
  final pulumi.Input<int?>? total,

  /// Type is the partition type value (e.g. "Full" or "Half").
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatable': ?allocatable,
      'attribute': ?attribute,
      'total': ?total,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatable: pulumi.decodeOptionalInput(
        map['allocatable'],
        pulumi.decodeInt,
      ),
      attribute: pulumi.decodeOptionalInput(
        map['attribute'],
        pulumi.decodeString,
      ),
      total: pulumi.decodeOptionalInput(map['total'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
