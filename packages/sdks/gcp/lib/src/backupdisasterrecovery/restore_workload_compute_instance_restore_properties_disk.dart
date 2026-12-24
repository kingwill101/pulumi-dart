// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_compute_instance_restore_properties_disk_disk_encryption_key.dart';
import 'restore_workload_compute_instance_restore_properties_disk_guest_os_feature.dart';
import 'restore_workload_compute_instance_restore_properties_disk_initialize_params.dart';

class const RestoreWorkloadComputeInstanceRestorePropertiesDisk({
  /// Optional. Specifies whether the disk will be auto-deleted when the instance is deleted.
  final pulumi.Input<bool?>? autoDelete,

  /// Optional. Indicates that this is a boot disk.
  final pulumi.Input<bool?>? boot,

  /// Optional. This is used as an identifier for the disks.
  final pulumi.Input<String?>? deviceName,

  /// Optional. Encrypts or decrypts a disk using a customer-supplied encryption key.
  /// Structure is documented below.
  final pulumi.Input<
    RestoreWorkloadComputeInstanceRestorePropertiesDiskDiskEncryptionKey?
  >?
  diskEncryptionKey,

  /// Optional. Specifies the disk interface to use for attaching this disk.
  /// Possible values are: `DISK_INTERFACE_UNSPECIFIED`, `SCSI`, `NVME`, `NVDIMM`, `ISCSI`.
  final pulumi.Input<String?>? diskInterface,

  /// Optional. The size of the disk in GB.
  final pulumi.Input<int?>? diskSizeGb,

  /// Output only. The URI of the disk type resource.
  final pulumi.Input<String?>? diskType,

  /// Optional. A list of features to enable on the guest operating system.
  /// Structure is documented below.
  final pulumi.Input<
    List<RestoreWorkloadComputeInstanceRestorePropertiesDiskGuestOsFeature>?
  >?
  guestOsFeatures,

  /// Optional. A zero-based index to this disk, where 0 is reserved for the boot disk.
  final pulumi.Input<int?>? index,

  /// Optional. Specifies the parameters to initialize this disk.
  /// Structure is documented below.
  final pulumi.Input<
    RestoreWorkloadComputeInstanceRestorePropertiesDiskInitializeParams?
  >?
  initializeParams,

  /// Optional. Type of the resource.
  final pulumi.Input<String?>? kind,

  /// Optional. Any valid publicly visible licenses.
  final pulumi.Input<List<String>?>? licenses,

  /// Optional. The mode in which to attach this disk.
  /// Possible values are: `DISK_MODE_UNSPECIFIED`, `READ_WRITE`, `READ_ONLY`, `LOCKED`.
  final pulumi.Input<String?>? mode,

  /// Optional. Specifies the saved state of the disk.
  /// Possible values are: `DISK_SAVED_STATE_UNSPECIFIED`, `PRESERVED`.
  final pulumi.Input<String?>? savedState,

  /// Optional. Specifies a valid partial or full URL to an existing Persistent Disk resource.
  final pulumi.Input<String?>? source,

  /// Optional. Specifies the type of the disk.
  /// Possible values are: `DISK_TYPE_UNSPECIFIED`, `SCRATCH`, `PERSISTENT`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': ?autoDelete,
      'boot': ?boot,
      'deviceName': ?deviceName,
      'diskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadComputeInstanceRestorePropertiesDiskDiskEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'diskInterface': ?diskInterface,
      'diskSizeGb': ?diskSizeGb,
      'diskType': ?diskType,
      'guestOsFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RestoreWorkloadComputeInstanceRestorePropertiesDiskGuestOsFeature
            >,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadComputeInstanceRestorePropertiesDiskGuestOsFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'index': ?index,
      'initializeParams':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadComputeInstanceRestorePropertiesDiskInitializeParams,
            Map<String, dynamic>
          >(initializeParams, (value) => value.toMap()),
      'kind': ?kind,
      'licenses': ?licenses,
      'mode': ?mode,
      'savedState': ?savedState,
      'source': ?source,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeOptionalInput(
        map['autoDelete'],
        pulumi.decodeBool,
      ),
      boot: pulumi.decodeOptionalInput(map['boot'], pulumi.decodeBool),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      diskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKey'],
        RestoreWorkloadComputeInstanceRestorePropertiesDiskDiskEncryptionKey
            .fromMap,
      ),
      diskInterface: pulumi.decodeOptionalInput(
        map['diskInterface'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      guestOsFeatures: pulumi.decodeOptionalInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadComputeInstanceRestorePropertiesDiskGuestOsFeature
              .fromMap,
        ),
      ),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeInt),
      initializeParams: pulumi.decodeOptionalObjectInput(
        map['initializeParams'],
        RestoreWorkloadComputeInstanceRestorePropertiesDiskInitializeParams
            .fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      licenses: pulumi.decodeOptionalInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      savedState: pulumi.decodeOptionalInput(
        map['savedState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
