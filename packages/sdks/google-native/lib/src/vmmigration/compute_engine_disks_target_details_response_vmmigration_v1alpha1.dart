// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disks_migration_vm_target_details_response_vmmigration_v1alpha1.dart';
import 'persistent_disk_response_vmmigration_v1alpha1.dart';

/// ComputeEngineDisksTargetDetails is a collection of created Persistent Disks details.
class const ComputeEngineDisksTargetDetailsResponseVmmigrationV1alpha1({
  /// The details of each created Persistent Disk.
  required final pulumi.Input<List<PersistentDiskResponseVmmigrationV1alpha1>>
  disks,

  /// Details of the disks-only migration target.
  required final pulumi.Input<Map<String, dynamic>> disksTargetDetails,

  /// Details for the VM the migrated data disks are attached to.
  required final pulumi.Input<
    DisksMigrationVmTargetDetailsResponseVmmigrationV1alpha1
  >
  vmTargetDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          pulumi.Input.mapInputValue<
            List<PersistentDiskResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  PersistentDiskResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disksTargetDetails': disksTargetDetails,
      'vmTargetDetails':
          pulumi.Input.mapInputValue<
            DisksMigrationVmTargetDetailsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(vmTargetDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          PersistentDiskResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      disksTargetDetails: pulumi.decodeInput(
        map['disksTargetDetails'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      vmTargetDetails: pulumi.decodeObjectInput(
        map['vmTargetDetails'],
        DisksMigrationVmTargetDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
