// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_disk_initialize_params_response.dart';
import 'runtime_guest_os_feature_response.dart';

/// A Local attached disk resource.
class const LocalDiskResponse({
  /// Optional. Output only. Specifies whether the disk will be auto-deleted when the instance is deleted (but not when the disk is detached from the instance).
  required final pulumi.Input<bool> autoDelete,

  /// Optional. Output only. Indicates that this is a boot disk. The virtual machine will use the first partition of the disk for its root filesystem.
  required final pulumi.Input<bool> boot,

  /// Optional. Output only. Specifies a unique device name of your choice that is reflected into the `/dev/disk/by-id/google-*` tree of a Linux operating system running within the instance. This name can be used to reference the device for mounting, resizing, and so on, from within the instance. If not specified, the server chooses a default device name to apply to this disk, in the form persistent-disk-x, where x is a number assigned by Google Compute Engine. This field is only applicable for persistent disks.
  required final pulumi.Input<String> deviceName,

  /// Indicates a list of features to enable on the guest operating system. Applicable only for bootable images. Read Enabling guest operating system features to see a list of available options.
  required final pulumi.Input<List<RuntimeGuestOsFeatureResponse>>
  guestOsFeatures,

  /// A zero-based index to this disk, where 0 is reserved for the boot disk. If you have many disks attached to an instance, each disk would have a unique index number.
  required final pulumi.Input<int> index,

  /// Input only. Specifies the parameters for a new disk that will be created alongside the new instance. Use initialization parameters to create boot disks or local SSDs attached to the new instance. This property is mutually exclusive with the source property; you can only define one or the other, but not both.
  required final pulumi.Input<LocalDiskInitializeParamsResponse>
  initializeParams,

  /// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI. Persistent disks must always use SCSI and the request will fail if you attempt to attach a persistent disk in any other format than SCSI. Local SSDs can use either NVME or SCSI. For performance characteristics of SCSI over NVMe, see Local SSD performance. Valid values: * `NVME` * `SCSI`
  required final pulumi.Input<String> interface,

  /// Type of the resource. Always compute#attachedDisk for attached disks.
  required final pulumi.Input<String> kind,

  /// Any valid publicly visible licenses.
  required final pulumi.Input<List<String>> licenses,

  /// The mode in which to attach this disk, either `READ_WRITE` or `READ_ONLY`. If not specified, the default is to attach the disk in `READ_WRITE` mode. Valid values: * `READ_ONLY` * `READ_WRITE`
  required final pulumi.Input<String> mode,

  /// Specifies a valid partial or full URL to an existing Persistent Disk resource.
  required final pulumi.Input<String> source,

  /// Specifies the type of the disk, either `SCRATCH` or `PERSISTENT`. If not specified, the default is `PERSISTENT`. Valid values: * `PERSISTENT` * `SCRATCH`
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': autoDelete,
      'boot': boot,
      'deviceName': deviceName,
      'guestOsFeatures':
          pulumi.Input.mapInputValue<
            List<RuntimeGuestOsFeatureResponse>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  RuntimeGuestOsFeatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'index': index,
      'initializeParams':
          pulumi.Input.mapInputValue<
            LocalDiskInitializeParamsResponse,
            Map<String, dynamic>
          >(initializeParams, (value) => value.toMap()),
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
      guestOsFeatures: pulumi.decodeInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          RuntimeGuestOsFeatureResponse.fromMap,
        ),
      ),
      index: pulumi.decodeInput(map['index'], pulumi.decodeInt),
      initializeParams: pulumi.decodeObjectInput(
        map['initializeParams'],
        LocalDiskInitializeParamsResponse.fromMap,
      ),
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
