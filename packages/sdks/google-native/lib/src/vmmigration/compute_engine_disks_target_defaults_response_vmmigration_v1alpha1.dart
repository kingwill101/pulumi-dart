// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disks_migration_vm_target_defaults_response_vmmigration_v1alpha1.dart';
import 'persistent_disk_defaults_response_vmmigration_v1alpha1.dart';

/// ComputeEngineDisksTargetDefaults is a collection of details for creating Persistent Disks in a target Compute Engine project.
class const ComputeEngineDisksTargetDefaultsResponseVmmigrationV1alpha1({
  /// The details of each Persistent Disk to create.
  required final pulumi.Input<
    List<PersistentDiskDefaultsResponseVmmigrationV1alpha1>
  >
  disks,

  /// Details of the disk only migration target.
  required final pulumi.Input<Map<String, dynamic>> disksTargetDefaults,

  /// The full path of the resource of type TargetProject which represents the Compute Engine project in which to create the Persistent Disks.
  required final pulumi.Input<String> targetProject,

  /// Details of the VM migration target.
  required final pulumi.Input<
    DisksMigrationVmTargetDefaultsResponseVmmigrationV1alpha1
  >
  vmTargetDefaults,

  /// The zone in which to create the Persistent Disks.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          pulumi.Input.mapInputValue<
            List<PersistentDiskDefaultsResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  PersistentDiskDefaultsResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disksTargetDefaults': disksTargetDefaults,
      'targetProject': targetProject,
      'vmTargetDefaults':
          pulumi.Input.mapInputValue<
            DisksMigrationVmTargetDefaultsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(vmTargetDefaults, (value) => value.toMap()),
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          PersistentDiskDefaultsResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      disksTargetDefaults: pulumi.decodeInput(
        map['disksTargetDefaults'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      targetProject: pulumi.decodeInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
      vmTargetDefaults: pulumi.decodeObjectInput(
        map['vmTargetDefaults'],
        DisksMigrationVmTargetDefaultsResponseVmmigrationV1alpha1.fromMap,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
