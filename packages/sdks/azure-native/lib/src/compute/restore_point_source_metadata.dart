// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_point_source_vmstorage_profile.dart';

/// Describes the properties of the Virtual Machine for which the restore point was created. The properties provided are a subset and the snapshot of the overall Virtual Machine properties captured at the time of the restore point creation.
class const RestorePointSourceMetadata({
  /// Gets the storage profile.
  final pulumi.Input<RestorePointSourceVMStorageProfile?>? storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointSourceVMStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        RestorePointSourceVMStorageProfile.fromMap,
      ),
    );
  }
}
