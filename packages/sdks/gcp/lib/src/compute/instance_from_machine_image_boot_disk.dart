// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_from_machine_image_boot_disk_initialize_params.dart';

class const InstanceFromMachineImageBootDisk({
  /// Whether the disk will be auto-deleted when the instance is deleted.
  final pulumi.Input<bool?>? autoDelete,

  /// Name with which attached disk will be accessible under /dev/disk/by-id/
  final pulumi.Input<String?>? deviceName,

  /// A 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to encrypt this disk. Only one of kms_key_self_link, diskEncryptionKeyRaw and diskEncryptionKeyRsa may be set.
  final pulumi.Input<String?>? diskEncryptionKeyRaw,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, diskEncryptionKeyRaw and diskEncryptionKeyRsa may be set.
  final pulumi.Input<String?>? diskEncryptionKeyRsa,

  /// The RFC 4648 base64 encoded SHA-256 hash of the customer-supplied encryption key that protects this resource.
  final pulumi.Input<String?>? diskEncryptionKeySha256,

  /// The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used
  final pulumi.Input<String?>? diskEncryptionServiceAccount,

  /// Whether to force attach the regional disk even if it's currently attached to another instance. If you try to force attach a zonal disk to an instance, you will receive an error. Setting this parameter cause VM recreation.
  final pulumi.Input<bool?>? forceAttach,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images.
  final pulumi.Input<List<String>?>? guestOsFeatures,

  /// Parameters with which a disk was created alongside the instance.
  final pulumi.Input<InstanceFromMachineImageBootDiskInitializeParams?>?
  initializeParams,

  /// The disk interface used for attaching this disk. One of SCSI or NVME. (This field is shared with attachedDisk and only used for specific cases, please don't specify this field without advice from Google.)
  final pulumi.Input<String?>? interface,

  /// The selfLink of the encryption key that is stored in Google Cloud KMS to encrypt this disk. Only one of kms_key_self_link, diskEncryptionKeyRaw and diskEncryptionKeyRsa may be set.
  final pulumi.Input<String?>? kmsKeySelfLink,

  /// Read/write mode for the disk. One of "READ_ONLY" or "READ_WRITE".
  final pulumi.Input<String?>? mode,

  /// The name or selfLink of the disk attached to this instance.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': ?autoDelete,
      'deviceName': ?deviceName,
      'diskEncryptionKeyRaw': ?diskEncryptionKeyRaw,
      'diskEncryptionKeyRsa': ?diskEncryptionKeyRsa,
      'diskEncryptionKeySha256': ?diskEncryptionKeySha256,
      'diskEncryptionServiceAccount': ?diskEncryptionServiceAccount,
      'forceAttach': ?forceAttach,
      'guestOsFeatures': ?guestOsFeatures,
      'initializeParams':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageBootDiskInitializeParams,
            Map<String, dynamic>
          >(initializeParams, (value) => value.toMap()),
      'interface': ?interface,
      'kmsKeySelfLink': ?kmsKeySelfLink,
      'mode': ?mode,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeOptionalInput(
        map['autoDelete'],
        pulumi.decodeBool,
      ),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      diskEncryptionKeyRaw: pulumi.decodeOptionalInput(
        map['diskEncryptionKeyRaw'],
        pulumi.decodeString,
      ),
      diskEncryptionKeyRsa: pulumi.decodeOptionalInput(
        map['diskEncryptionKeyRsa'],
        pulumi.decodeString,
      ),
      diskEncryptionKeySha256: pulumi.decodeOptionalInput(
        map['diskEncryptionKeySha256'],
        pulumi.decodeString,
      ),
      diskEncryptionServiceAccount: pulumi.decodeOptionalInput(
        map['diskEncryptionServiceAccount'],
        pulumi.decodeString,
      ),
      forceAttach: pulumi.decodeOptionalInput(
        map['forceAttach'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeOptionalInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      initializeParams: pulumi.decodeOptionalObjectInput(
        map['initializeParams'],
        InstanceFromMachineImageBootDiskInitializeParams.fromMap,
      ),
      interface: pulumi.decodeOptionalInput(
        map['interface'],
        pulumi.decodeString,
      ),
      kmsKeySelfLink: pulumi.decodeOptionalInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
