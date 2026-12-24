// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabaseResourcePoolSummary({
  /// Available compute capacity.
  required final pulumi.Input<int> availableComputeCapacity,

  /// Available storage capacity in TB.
  required final pulumi.Input<double> availableStorageCapacityInTbs,

  /// Whether the resource pool is disabled.
  required final pulumi.Input<bool> isDisabled,

  /// Number of databases the pool can contain.
  required final pulumi.Input<int> poolSize,

  /// Pool storage size in TB.
  required final pulumi.Input<int> poolStorageSizeInTbs,

  /// Total compute capacity.
  required final pulumi.Input<int> totalComputeCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableComputeCapacity': availableComputeCapacity,
      'availableStorageCapacityInTbs': availableStorageCapacityInTbs,
      'isDisabled': isDisabled,
      'poolSize': poolSize,
      'poolStorageSizeInTbs': poolStorageSizeInTbs,
      'totalComputeCapacity': totalComputeCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableComputeCapacity: pulumi.decodeInput(
        map['availableComputeCapacity'],
        pulumi.decodeInt,
      ),
      availableStorageCapacityInTbs: pulumi.decodeInput(
        map['availableStorageCapacityInTbs'],
        pulumi.decodeNumber,
      ),
      isDisabled: pulumi.decodeInput(map['isDisabled'], pulumi.decodeBool),
      poolSize: pulumi.decodeInput(map['poolSize'], pulumi.decodeInt),
      poolStorageSizeInTbs: pulumi.decodeInput(
        map['poolStorageSizeInTbs'],
        pulumi.decodeInt,
      ),
      totalComputeCapacity: pulumi.decodeInput(
        map['totalComputeCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
