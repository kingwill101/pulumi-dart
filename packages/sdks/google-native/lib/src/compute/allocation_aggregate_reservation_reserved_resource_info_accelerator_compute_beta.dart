// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllocationAggregateReservationReservedResourceInfoAcceleratorComputeBeta({
  /// Number of accelerators of specified type.
  final pulumi.Input<int?>? acceleratorCount,

  /// Full or partial URL to accelerator type. e.g. "projects/{PROJECT}/zones/{ZONE}/acceleratorTypes/ct4l"
  final pulumi.Input<String?>? acceleratorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': ?acceleratorCount,
      'acceleratorType': ?acceleratorType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
    );
  }
}
