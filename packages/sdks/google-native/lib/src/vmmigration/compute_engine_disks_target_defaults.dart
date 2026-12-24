// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disks_migration_vm_target_defaults.dart';
import 'persistent_disk_defaults.dart';

/// ComputeEngineDisksTargetDefaults is a collection of details for creating Persistent Disks in a target Compute Engine project.
class const ComputeEngineDisksTargetDefaults({
  /// The details of each Persistent Disk to create.
  final pulumi.Input<List<PersistentDiskDefaults>?>? disks,

  /// Details of the disk only migration target.
  final pulumi.Input<Map<String, dynamic>?>? disksTargetDefaults,

  /// The full path of the resource of type TargetProject which represents the Compute Engine project in which to create the Persistent Disks.
  final pulumi.Input<String?>? targetProject,

  /// Details of the VM migration target.
  final pulumi.Input<DisksMigrationVmTargetDefaults?>? vmTargetDefaults,

  /// The zone in which to create the Persistent Disks.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PersistentDiskDefaults>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  PersistentDiskDefaults,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disksTargetDefaults': ?disksTargetDefaults,
      'targetProject': ?targetProject,
      'vmTargetDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            DisksMigrationVmTargetDefaults,
            Map<String, dynamic>
          >(vmTargetDefaults, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) =>
            pulumi.decodeObjectList(value, PersistentDiskDefaults.fromMap),
      ),
      disksTargetDefaults: pulumi.decodeOptionalInput(
        map['disksTargetDefaults'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      targetProject: pulumi.decodeOptionalInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
      vmTargetDefaults: pulumi.decodeOptionalObjectInput(
        map['vmTargetDefaults'],
        DisksMigrationVmTargetDefaults.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
