// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Creator resource properties
class const CreatorPropertiesResponse({
  /// The consumed storage unit size in bytes for the creator resource.
  final pulumi.Input<int?>? consumedStorageUnitSizeInBytes,

  /// The state of the resource provisioning, terminal states: Succeeded, Failed, Canceled
  required final pulumi.Input<String> provisioningState,

  /// The storage units to be allocated. Integer values from 1 to 100, inclusive.
  required final pulumi.Input<int> storageUnits,

  /// The total allocated storage unit size in bytes for the creator resource.
  final pulumi.Input<int?>? totalStorageUnitSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumedStorageUnitSizeInBytes': ?consumedStorageUnitSizeInBytes,
      'provisioningState': provisioningState,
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageUnits: pulumi.decodeInput(map['storageUnits'], pulumi.decodeInt),
      totalStorageUnitSizeInBytes: pulumi.decodeOptionalInput(
        map['totalStorageUnitSizeInBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
