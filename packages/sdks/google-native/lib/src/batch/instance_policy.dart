// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator.dart';
import 'attached_disk.dart';
import 'disk.dart';
import 'instance_policy_provisioning_model.dart';

/// InstancePolicy describes an instance type and resources attached to each VM created by this InstancePolicy.
class const InstancePolicy({
  /// The accelerators attached to each VM instance.
  final pulumi.Input<List<Accelerator>?>? accelerators,

  /// Boot disk to be created and attached to each VM by this InstancePolicy. Boot disk will be deleted when the VM is deleted. Batch API now only supports booting from image.
  final pulumi.Input<Disk?>? bootDisk,

  /// Non-boot disks to be attached for each VM created by this InstancePolicy. New disks will be deleted when the VM is deleted. A non-boot disk is a disk that can be of a device with a file system or a raw storage drive that is not ready for data storage and accessing.
  final pulumi.Input<List<AttachedDisk>?>? disks,

  /// The Compute Engine machine type.
  final pulumi.Input<String?>? machineType,

  /// The minimum CPU platform. See https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform.
  final pulumi.Input<String?>? minCpuPlatform,

  /// The provisioning model.
  final pulumi.Input<InstancePolicyProvisioningModel?>? provisioningModel,

  /// Optional. If specified, VMs will consume only the specified reservation. If not specified (default), VMs will consume any applicable reservation.
  final pulumi.Input<String?>? reservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<Accelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<Accelerator, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'bootDisk':
          ?pulumi.Input.mapOptionalInputValue<Disk, Map<String, dynamic>>(
            bootDisk,
            (value) => value.toMap(),
          ),
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttachedDisk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<AttachedDisk, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'machineType': ?machineType,
      'minCpuPlatform': ?minCpuPlatform,
      'provisioningModel':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePolicyProvisioningModel,
            String
          >(provisioningModel, (value) => value.wireValue),
      'reservation': ?reservation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(value, Accelerator.fromMap),
      ),
      bootDisk: pulumi.decodeOptionalObjectInput(map['bootDisk'], Disk.fromMap),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, AttachedDisk.fromMap),
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      provisioningModel: pulumi.decodeEnumOptionalInput(
        map['provisioningModel'],
        InstancePolicyProvisioningModel.fromValue,
      ),
      reservation: pulumi.decodeOptionalInput(
        map['reservation'],
        pulumi.decodeString,
      ),
    );
  }
}
