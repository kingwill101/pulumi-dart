// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_response.dart';
import 'attached_disk_response.dart';
import 'disk_response.dart';

/// InstancePolicy describes an instance type and resources attached to each VM created by this InstancePolicy.
class const InstancePolicyResponse({
  /// The accelerators attached to each VM instance.
  required final pulumi.Input<List<AcceleratorResponse>> accelerators,

  /// Boot disk to be created and attached to each VM by this InstancePolicy. Boot disk will be deleted when the VM is deleted. Batch API now only supports booting from image.
  required final pulumi.Input<DiskResponse> bootDisk,

  /// Non-boot disks to be attached for each VM created by this InstancePolicy. New disks will be deleted when the VM is deleted. A non-boot disk is a disk that can be of a device with a file system or a raw storage drive that is not ready for data storage and accessing.
  required final pulumi.Input<List<AttachedDiskResponse>> disks,

  /// The Compute Engine machine type.
  required final pulumi.Input<String> machineType,

  /// The minimum CPU platform. See https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform.
  required final pulumi.Input<String> minCpuPlatform,

  /// The provisioning model.
  required final pulumi.Input<String> provisioningModel,

  /// Optional. If specified, VMs will consume only the specified reservation. If not specified (default), VMs will consume any applicable reservation.
  required final pulumi.Input<String> reservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorResponse>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDisk':
          pulumi.Input.mapInputValue<DiskResponse, Map<String, dynamic>>(
            bootDisk,
            (value) => value.toMap(),
          ),
      'disks':
          pulumi.Input.mapInputValue<
            List<AttachedDiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'machineType': machineType,
      'minCpuPlatform': minCpuPlatform,
      'provisioningModel': provisioningModel,
      'reservation': reservation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(value, AcceleratorResponse.fromMap),
      ),
      bootDisk: pulumi.decodeObjectInput(map['bootDisk'], DiskResponse.fromMap),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, AttachedDiskResponse.fromMap),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      provisioningModel: pulumi.decodeInput(
        map['provisioningModel'],
        pulumi.decodeString,
      ),
      reservation: pulumi.decodeInput(map['reservation'], pulumi.decodeString),
    );
  }
}
