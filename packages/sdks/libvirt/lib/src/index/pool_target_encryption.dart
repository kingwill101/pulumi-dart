// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_target_encryption_cipher.dart';
import 'pool_target_encryption_ivgen.dart';
import 'pool_target_encryption_secret.dart';

class const PoolTargetEncryption({
  /// Sets the encryption cipher for the storage volume to be applied.
  final pulumi.Input<PoolTargetEncryptionCipher?>? cipher,

  /// Defines the format of the encryption for the storage volume.
  required final pulumi.Input<String> format,

  /// Controls the initialization vector generation settings for the encryption.
  final pulumi.Input<PoolTargetEncryptionIvgen?>? ivgen,

  /// Provides the configuration for the secret used in the encryption process.
  final pulumi.Input<PoolTargetEncryptionSecret?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cipher':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTargetEncryptionCipher,
            Map<String, dynamic>
          >(cipher, (value) => value.toMap()),
      'format': format,
      'ivgen':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTargetEncryptionIvgen,
            Map<String, dynamic>
          >(ivgen, (value) => value.toMap()),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTargetEncryptionSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipher: pulumi.decodeOptionalObjectInput(
        map['cipher'],
        PoolTargetEncryptionCipher.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      ivgen: pulumi.decodeOptionalObjectInput(
        map['ivgen'],
        PoolTargetEncryptionIvgen.fromMap,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        PoolTargetEncryptionSecret.fromMap,
      ),
    );
  }
}
