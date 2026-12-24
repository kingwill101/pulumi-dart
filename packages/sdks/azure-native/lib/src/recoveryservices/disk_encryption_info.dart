// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_key_info.dart';
import 'key_encryption_key_info.dart';

/// Recovery disk encryption info (BEK and KEK).
class const DiskEncryptionInfo({
  /// The recovery KeyVault reference for secret.
  final pulumi.Input<DiskEncryptionKeyInfo?>? diskEncryptionKeyInfo,

  /// The recovery KeyVault reference for key.
  final pulumi.Input<KeyEncryptionKeyInfo?>? keyEncryptionKeyInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKeyInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionKeyInfo,
            Map<String, dynamic>
          >(diskEncryptionKeyInfo, (value) => value.toMap()),
      'keyEncryptionKeyInfo':
          ?pulumi.Input.mapOptionalInputValue<
            KeyEncryptionKeyInfo,
            Map<String, dynamic>
          >(keyEncryptionKeyInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKeyInfo: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKeyInfo'],
        DiskEncryptionKeyInfo.fromMap,
      ),
      keyEncryptionKeyInfo: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKeyInfo'],
        KeyEncryptionKeyInfo.fromMap,
      ),
    );
  }
}
