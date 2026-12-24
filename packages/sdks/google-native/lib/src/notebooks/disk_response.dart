// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_os_feature_response.dart';

/// An instance-attached disk resource.
class const DiskResponse({
  /// Indicates whether the disk will be auto-deleted when the instance is deleted (but not when the disk is detached from the instance).
  required final pulumi.Input<bool> autoDelete,

  /// Indicates that this is a boot disk. The virtual machine will use the first partition of the disk for its root filesystem.
  required final pulumi.Input<bool> boot,

  /// Indicates a unique device name of your choice that is reflected into the `/dev/disk/by-id/google-*` tree of a Linux operating system running within the instance. This name can be used to reference the device for mounting, resizing, and so on, from within the instance. If not specified, the server chooses a default device name to apply to this disk, in the form persistent-disk-x, where x is a number assigned by Google Compute Engine.This field is only applicable for persistent disks.
  required final pulumi.Input<String> deviceName,

  /// Indicates the size of the disk in base-2 GB.
  required final pulumi.Input<String> diskSizeGb,

  /// Indicates a list of features to enable on the guest operating system. Applicable only for bootable images. Read Enabling guest operating system features to see a list of available options.
  required final pulumi.Input<List<GuestOsFeatureResponse>> guestOsFeatures,

  /// A zero-based index to this disk, where 0 is reserved for the boot disk. If you have many disks attached to an instance, each disk would have a unique index number.
  required final pulumi.Input<String> index,

  /// Indicates the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI. Persistent disks must always use SCSI and the request will fail if you attempt to attach a persistent disk in any other format than SCSI. Local SSDs can use either NVME or SCSI. For performance characteristics of SCSI over NVMe, see Local SSD performance. Valid values: * `NVME` * `SCSI`
  required final pulumi.Input<String> interface,

  /// Type of the resource. Always compute#attachedDisk for attached disks.
  required final pulumi.Input<String> kind,

  /// A list of publicly visible licenses. Reserved for Google's use. A License represents billing and aggregate usage data for public and marketplace images.
  required final pulumi.Input<List<String>> licenses,

  /// The mode in which to attach this disk, either `READ_WRITE` or `READ_ONLY`. If not specified, the default is to attach the disk in `READ_WRITE` mode. Valid values: * `READ_ONLY` * `READ_WRITE`
  required final pulumi.Input<String> mode,

  /// Indicates a valid partial or full URL to an existing Persistent Disk resource.
  required final pulumi.Input<String> source,

  /// Indicates the type of the disk, either `SCRATCH` or `PERSISTENT`. Valid values: * `PERSISTENT` * `SCRATCH`
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': autoDelete,
      'boot': boot,
      'deviceName': deviceName,
      'diskSizeGb': diskSizeGb,
      'guestOsFeatures':
          pulumi.Input.mapInputValue<
            List<GuestOsFeatureResponse>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  GuestOsFeatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'index': index,
      'interface': interface,
      'kind': kind,
      'licenses': licenses,
      'mode': mode,
      'source': source,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeInput(map['autoDelete'], pulumi.decodeBool),
      boot: pulumi.decodeInput(map['boot'], pulumi.decodeBool),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      guestOsFeatures: pulumi.decodeInput(
        map['guestOsFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, GuestOsFeatureResponse.fromMap),
      ),
      index: pulumi.decodeInput(map['index'], pulumi.decodeString),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      licenses: pulumi.decodeInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
