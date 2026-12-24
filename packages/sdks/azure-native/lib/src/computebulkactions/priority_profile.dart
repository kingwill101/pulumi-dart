// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains properties that are applicable to both Spot and Regular.
class const PriorityProfile({
  /// Allocation strategy to follow when determining the VM sizes distribution.
  final pulumi.Input<dynamic>? allocationStrategy,

  /// Eviction Policy to follow when evicting Spot VMs.
  final pulumi.Input<dynamic>? evictionPolicy,

  /// Price per hour of each Spot VM will never exceed this.
  final pulumi.Input<double?>? maxPricePerVM,

  /// Specifies the type of Virtual Machine.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'evictionPolicy': ?evictionPolicy,
      'maxPricePerVM': ?maxPricePerVM,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        (value) => value,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        (value) => value,
      ),
      maxPricePerVM: pulumi.decodeOptionalInput(
        map['maxPricePerVM'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
