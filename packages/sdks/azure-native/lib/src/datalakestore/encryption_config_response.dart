// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_meta_info_response.dart';

/// The encryption configuration for the account.
class const EncryptionConfigResponse({
  /// The Key Vault information for connecting to user managed encryption keys.
  final pulumi.Input<KeyVaultMetaInfoResponse?>? keyVaultMetaInfo,

  /// The type of encryption configuration being used. Currently the only supported types are 'UserManaged' and 'ServiceManaged'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultMetaInfo':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultMetaInfoResponse,
            Map<String, dynamic>
          >(keyVaultMetaInfo, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultMetaInfo: pulumi.decodeOptionalObjectInput(
        map['keyVaultMetaInfo'],
        KeyVaultMetaInfoResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
