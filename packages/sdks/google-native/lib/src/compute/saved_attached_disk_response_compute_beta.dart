// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key_response_compute_beta.dart';
import 'guest_os_feature_response_compute_beta.dart';

/// DEPRECATED: Please use compute#savedDisk instead. An instance-attached disk resource.
class const SavedAttachedDiskResponseComputeBeta({
  /// Specifies whether the disk will be auto-deleted when the instance is deleted (but not when the disk is detached from the instance).
  required final pulumi.Input<bool> autoDelete,

  /// Indicates that this is a boot disk. The virtual machine will use the first partition of the disk for its root filesystem.
  required final pulumi.Input<bool> boot,

  /// Specifies the name of the disk attached to the source instance.
  required final pulumi.Input<String> deviceName,

  /// The encryption key for the disk.
  required final pulumi.Input<CustomerEncryptionKeyResponseComputeBeta>
  diskEncryptionKey,

  /// The size of the disk in base-2 GB.
  required final pulumi.Input<String> diskSizeGb,

  /// URL of the disk type resource. For example: projects/project /zones/zone/diskTypes/pd-standard or pd-ssd
  required final pulumi.Input<String> diskType,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images. Read Enabling guest operating system features to see a list of available options.
  required final pulumi.Input<List<GuestOsFeatureResponseComputeBeta>>
  guestOsFeatures,

  /// Specifies zero-based index of the disk that is attached to the source instance.
  required final pulumi.Input<int> index,

  /// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME.
  required final pulumi.Input<String> interface,

  /// Type of the resource. Always compute#attachedDisk for attached disks.
  required final pulumi.Input<String> kind,

  /// Any valid publicly visible licenses.
  required final pulumi.Input<List<String>> licenses,

  /// The mode in which this disk is attached to the source instance, either READ_WRITE or READ_ONLY.
  required final pulumi.Input<String> mode,

  /// Specifies a URL of the disk attached to the source instance.
  required final pulumi.Input<String> source,

  /// A size of the storage used by the disk's snapshot by this machine image.
  required final pulumi.Input<String> storageBytes,

  /// An indicator whether storageBytes is in a stable state or it is being adjusted as a result of shared storage reallocation. This status can either be UPDATING, meaning the size of the snapshot is being updated, or UP_TO_DATE, meaning the size of the snapshot is up-to-date.
  required final pulumi.Input<String> storageBytesStatus,

  /// Specifies the type of the attached disk, either SCRATCH or PERSISTENT.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': autoDelete,
      'boot': boot,
      'deviceName': deviceName,
      'diskEncryptionKey':
          pulumi.Input.mapInputValue<
            CustomerEncryptionKeyResponseComputeBeta,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'guestOsFeatures':
          pulumi.Input.mapInputValue<
            List<GuestOsFeatureResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  GuestOsFeatureResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'index': index,
      'interface': interface,
      'kind': kind,
      'licenses': licenses,
      'mode': mode,
      'source': source,
      'storageBytes': storageBytes,
      'storageBytesStatus': storageBytesStatus,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeInput(map['autoDelete'], pulumi.decodeBool),
      boot: pulumi.decodeInput(map['boot'], pulumi.decodeBool),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      diskEncryptionKey: pulumi.decodeObjectInput(
        map['diskEncryptionKey'],
        CustomerEncryptionKeyResponseComputeBeta.fromMap,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      guestOsFeatures: pulumi.decodeInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GuestOsFeatureResponseComputeBeta.fromMap,
        ),
      ),
      index: pulumi.decodeInput(map['index'], pulumi.decodeInt),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      licenses: pulumi.decodeInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      storageBytes: pulumi.decodeInput(
        map['storageBytes'],
        pulumi.decodeString,
      ),
      storageBytesStatus: pulumi.decodeInput(
        map['storageBytesStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
