// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Creator resource properties
class const CreatorProperties({
  /// The consumed storage unit size in bytes for the creator resource.
  final pulumi.Input<int?>? consumedStorageUnitSizeInBytes,

  /// The storage units to be allocated. Integer values from 1 to 100, inclusive.
  required final pulumi.Input<int> storageUnits,

  /// The total allocated storage unit size in bytes for the creator resource.
  final pulumi.Input<int?>? totalStorageUnitSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumedStorageUnitSizeInBytes': ?consumedStorageUnitSizeInBytes,
      'storageUnits': storageUnits,
      'totalStorageUnitSizeInBytes': ?totalStorageUnitSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumedStorageUnitSizeInBytes: pulumi.decodeOptionalInput(
        map['consumedStorageUnitSizeInBytes'],
        pulumi.decodeInt,
      ),
      storageUnits: pulumi.decodeInput(map['storageUnits'], pulumi.decodeInt),
      totalStorageUnitSizeInBytes: pulumi.decodeOptionalInput(
        map['totalStorageUnitSizeInBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
