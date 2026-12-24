// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains properties that are applicable to both Spot and Regular.
class const PriorityProfileResponse({
  /// Allocation strategy to follow when determining the VM sizes distribution.
  final pulumi.Input<String?>? allocationStrategy,

  /// Eviction Policy to follow when evicting Spot VMs.
  final pulumi.Input<String?>? evictionPolicy,

  /// Price per hour of each Spot VM will never exceed this.
  final pulumi.Input<double?>? maxPricePerVM,

  /// Specifies the type of Virtual Machine.
  final pulumi.Input<String?>? type,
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
        pulumi.decodeString,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      maxPricePerVM: pulumi.decodeOptionalInput(
        map['maxPricePerVM'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
