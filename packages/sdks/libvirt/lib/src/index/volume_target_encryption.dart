// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_target_encryption_cipher.dart';
import 'volume_target_encryption_ivgen.dart';
import 'volume_target_encryption_secret.dart';

class const VolumeTargetEncryption({
  /// Sets the encryption cipher for the storage volume to be applied.
  final pulumi.Input<VolumeTargetEncryptionCipher?>? cipher,

  /// Defines the format of the encryption for the storage volume.
  required final pulumi.Input<String> format,

  /// Controls the initialization vector generation settings for the encryption.
  final pulumi.Input<VolumeTargetEncryptionIvgen?>? ivgen,

  /// Provides the configuration for the secret used in the encryption process.
  final pulumi.Input<VolumeTargetEncryptionSecret?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cipher':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetEncryptionCipher,
            Map<String, dynamic>
          >(cipher, (value) => value.toMap()),
      'format': format,
      'ivgen':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetEncryptionIvgen,
            Map<String, dynamic>
          >(ivgen, (value) => value.toMap()),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetEncryptionSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipher: pulumi.decodeOptionalObjectInput(
        map['cipher'],
        VolumeTargetEncryptionCipher.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      ivgen: pulumi.decodeOptionalObjectInput(
        map['ivgen'],
        VolumeTargetEncryptionIvgen.fromMap,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        VolumeTargetEncryptionSecret.fromMap,
      ),
    );
  }
}
