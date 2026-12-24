// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_type.dart';
import 'key_vault_meta_info.dart';

/// The encryption configuration for the account.
class const EncryptionConfig({
  /// The Key Vault information for connecting to user managed encryption keys.
  final pulumi.Input<KeyVaultMetaInfo?>? keyVaultMetaInfo,

  /// The type of encryption configuration being used. Currently the only supported types are 'UserManaged' and 'ServiceManaged'.
  required final pulumi.Input<EncryptionConfigType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultMetaInfo':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultMetaInfo,
            Map<String, dynamic>
          >(keyVaultMetaInfo, (value) => value.toMap()),
      'type': pulumi.Input.mapInputValue<EncryptionConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultMetaInfo: pulumi.decodeOptionalObjectInput(
        map['keyVaultMetaInfo'],
        KeyVaultMetaInfo.fromMap,
      ),
      type: pulumi.decodeEnumInput(map['type'], EncryptionConfigType.fromValue),
    );
  }
}
