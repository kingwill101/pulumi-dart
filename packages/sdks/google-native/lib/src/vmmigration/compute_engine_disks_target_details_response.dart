// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disks_migration_vm_target_details_response.dart';
import 'persistent_disk_response.dart';

/// ComputeEngineDisksTargetDetails is a collection of created Persistent Disks details.
class const ComputeEngineDisksTargetDetailsResponse({
  /// The details of each created Persistent Disk.
  required final pulumi.Input<List<PersistentDiskResponse>> disks,

  /// Details of the disks-only migration target.
  required final pulumi.Input<Map<String, dynamic>> disksTargetDetails,

  /// Details for the VM the migrated data disks are attached to.
  required final pulumi.Input<DisksMigrationVmTargetDetailsResponse>
  vmTargetDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          pulumi.Input.mapInputValue<
            List<PersistentDiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  PersistentDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disksTargetDetails': disksTargetDetails,
      'vmTargetDetails':
          pulumi.Input.mapInputValue<
            DisksMigrationVmTargetDetailsResponse,
            Map<String, dynamic>
          >(vmTargetDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeInput(
        map['disks'],
        (value) =>
            pulumi.decodeObjectList(value, PersistentDiskResponse.fromMap),
      ),
      disksTargetDetails: pulumi.decodeInput(
        map['disksTargetDetails'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      vmTargetDetails: pulumi.decodeObjectInput(
        map['vmTargetDetails'],
        DisksMigrationVmTargetDetailsResponse.fromMap,
      ),
    );
  }
}
