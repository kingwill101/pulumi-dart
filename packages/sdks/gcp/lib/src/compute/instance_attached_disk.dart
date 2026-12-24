// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceAttachedDisk({
  /// Name with which the attached disk will be accessible
  /// under `/dev/disk/by-id/google-*`
  final pulumi.Input<String?>? deviceName,

  /// A 256-bit [customer-supplied encryption key](https://cloud.google.com/compute/docs/disks/customer-supplied-encryption),
  /// encoded in [RFC 4648 base64](https://tools.ietf.org/html/rfc4648#section-4)
  /// to encrypt this disk. Only one of `kmsKeySelfLink`, `diskEncryptionKeyRsa` and `diskEncryptionKeyRaw`
  /// may be set.
  final pulumi.Input<String?>? diskEncryptionKeyRaw,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit [customer-supplied encryption key](https://cloud.google.com/compute/docs/disks/customer-supplied-encryption) to encrypt this disk. Only one of `kmsKeySelfLink`, `diskEncryptionKeyRsa` and `diskEncryptionKeyRaw`
  /// may be set.
  final pulumi.Input<String?>? diskEncryptionKeyRsa,

  /// The [RFC 4648 base64](https://tools.ietf.org/html/rfc4648#section-4)
  /// encoded SHA-256 hash of the [customer-supplied encryption key](https://cloud.google.com/compute/docs/disks/customer-supplied-encryption) that protects this resource.
  final pulumi.Input<String?>? diskEncryptionKeySha256,

  /// The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used.
  final pulumi.Input<String?>? diskEncryptionServiceAccount,

  /// boolean field that determines whether to force attach the regional
  /// disk even if it's currently attached to another instance. If you try to force attach a zonal
  /// disk to an instance, you will receive an error. Setting this parameter cause VM recreation.
  final pulumi.Input<bool?>? forceAttach,

  /// The selfLink of the encryption key that is
  /// stored in Google Cloud KMS to encrypt this disk. Only one of `kmsKeySelfLink`, `diskEncryptionKeyRsa` and `diskEncryptionKeyRaw`
  /// may be set.
  final pulumi.Input<String?>? kmsKeySelfLink,

  /// Either "READ_ONLY" or "READ_WRITE", defaults to "READ_WRITE"
  /// If you have a persistent disk with data that you want to share
  /// between multiple instances, detach it from any read-write instances and
  /// attach it to one or more instances in read-only mode.
  final pulumi.Input<String?>? mode,

  /// The name or selfLink of the disk to attach to this instance.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': ?deviceName,
      'diskEncryptionKeyRaw': ?diskEncryptionKeyRaw,
      'diskEncryptionKeyRsa': ?diskEncryptionKeyRsa,
      'diskEncryptionKeySha256': ?diskEncryptionKeySha256,
      'diskEncryptionServiceAccount': ?diskEncryptionServiceAccount,
      'forceAttach': ?forceAttach,
      'kmsKeySelfLink': ?kmsKeySelfLink,
      'mode': ?mode,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      kmsKeySelfLink: pulumi.decodeOptionalInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
