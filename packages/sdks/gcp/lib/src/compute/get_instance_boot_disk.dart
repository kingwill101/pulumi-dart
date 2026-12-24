// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_boot_disk_initialize_param.dart';

class const GetInstanceBootDisk({
  /// Whether the disk will be auto-deleted when the instance is deleted.
  required final pulumi.Input<bool> autoDelete,

  /// Name with which the attached disk is accessible
  /// under `/dev/disk/by-id/`
  required final pulumi.Input<String> deviceName,

  /// A 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to encrypt this disk. Only one of kms_key_self_link, diskEncryptionKeyRaw and diskEncryptionKeyRsa may be set.
  required final pulumi.Input<String> diskEncryptionKeyRaw,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, diskEncryptionKeyRaw and diskEncryptionKeyRsa may be set.
  required final pulumi.Input<String> diskEncryptionKeyRsa,

  /// The [RFC 4648 base64](https://tools.ietf.org/html/rfc4648#section-4)
  /// encoded SHA-256 hash of the [customer-supplied encryption key](https://cloud.google.com/compute/docs/disks/customer-supplied-encryption) that protects this resource.
  required final pulumi.Input<String> diskEncryptionKeySha256,

  /// The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used
  required final pulumi.Input<String> diskEncryptionServiceAccount,

  /// Whether to force attach the regional disk even if it's currently attached to another instance. If you try to force attach a zonal disk to an instance, you will receive an error. Setting this parameter cause VM recreation.
  required final pulumi.Input<bool> forceAttach,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images.
  required final pulumi.Input<List<String>> guestOsFeatures,

  /// Parameters with which a disk was created alongside the instance.
  /// Structure is documented below.
  required final pulumi.Input<List<GetInstanceBootDiskInitializeParam>>
  initializeParams,

  /// The disk interface used for attaching this disk. One of `SCSI` or `NVME`.
  required final pulumi.Input<String> interface,

  /// The selfLink of the encryption key that is stored in Google Cloud KMS to encrypt this disk. Only one of kms_key_self_link, diskEncryptionKeyRaw and diskEncryptionKeyRsa may be set.
  required final pulumi.Input<String> kmsKeySelfLink,

  /// Read/write mode for the disk. One of `"READ_ONLY"` or `"READ_WRITE"`.
  required final pulumi.Input<String> mode,

  /// The selfLink of the disk attached to this instance.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': autoDelete,
      'deviceName': deviceName,
      'diskEncryptionKeyRaw': diskEncryptionKeyRaw,
      'diskEncryptionKeyRsa': diskEncryptionKeyRsa,
      'diskEncryptionKeySha256': diskEncryptionKeySha256,
      'diskEncryptionServiceAccount': diskEncryptionServiceAccount,
      'forceAttach': forceAttach,
      'guestOsFeatures': guestOsFeatures,
      'initializeParams':
          pulumi.Input.mapInputValue<
            List<GetInstanceBootDiskInitializeParam>,
            List<Map<String, dynamic>>
          >(
            initializeParams,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceBootDiskInitializeParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interface': interface,
      'kmsKeySelfLink': kmsKeySelfLink,
      'mode': mode,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeInput(map['autoDelete'], pulumi.decodeBool),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      diskEncryptionKeyRaw: pulumi.decodeInput(
        map['diskEncryptionKeyRaw'],
        pulumi.decodeString,
      ),
      diskEncryptionKeyRsa: pulumi.decodeInput(
        map['diskEncryptionKeyRsa'],
        pulumi.decodeString,
      ),
      diskEncryptionKeySha256: pulumi.decodeInput(
        map['diskEncryptionKeySha256'],
        pulumi.decodeString,
      ),
      diskEncryptionServiceAccount: pulumi.decodeInput(
        map['diskEncryptionServiceAccount'],
        pulumi.decodeString,
      ),
      forceAttach: pulumi.decodeInput(map['forceAttach'], pulumi.decodeBool),
      guestOsFeatures: pulumi.decodeInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      initializeParams: pulumi.decodeInput(
        map['initializeParams'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceBootDiskInitializeParam.fromMap,
        ),
      ),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      kmsKeySelfLink: pulumi.decodeInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
