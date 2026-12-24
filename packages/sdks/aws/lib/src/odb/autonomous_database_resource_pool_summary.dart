// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseResourcePoolSummary({
  /// Available compute capacity.
  final pulumi.Input<int?>? availableComputeCapacity,

  /// Available storage capacity in TB.
  final pulumi.Input<double?>? availableStorageCapacityInTbs,

  /// Whether the resource pool is disabled.
  final pulumi.Input<bool?>? isDisabled,

  /// Number of Autonomous Databases the pool can contain.
  final pulumi.Input<int?>? poolSize,

  /// Pool storage size in TB.
  final pulumi.Input<int?>? poolStorageSizeInTbs,

  /// Total compute capacity.
  final pulumi.Input<int?>? totalComputeCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableComputeCapacity': ?availableComputeCapacity,
      'availableStorageCapacityInTbs': ?availableStorageCapacityInTbs,
      'isDisabled': ?isDisabled,
      'poolSize': ?poolSize,
      'poolStorageSizeInTbs': ?poolStorageSizeInTbs,
      'totalComputeCapacity': ?totalComputeCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableComputeCapacity: pulumi.decodeOptionalInput(
        map['availableComputeCapacity'],
        pulumi.decodeInt,
      ),
      availableStorageCapacityInTbs: pulumi.decodeOptionalInput(
        map['availableStorageCapacityInTbs'],
        pulumi.decodeNumber,
      ),
      isDisabled: pulumi.decodeOptionalInput(
        map['isDisabled'],
        pulumi.decodeBool,
      ),
      poolSize: pulumi.decodeOptionalInput(map['poolSize'], pulumi.decodeInt),
      poolStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['poolStorageSizeInTbs'],
        pulumi.decodeInt,
      ),
      totalComputeCapacity: pulumi.decodeOptionalInput(
        map['totalComputeCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
