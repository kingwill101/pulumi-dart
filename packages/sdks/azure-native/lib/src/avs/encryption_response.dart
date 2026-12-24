// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key_vault_properties_response.dart';

/// The properties of customer managed encryption key
class const EncryptionResponse({
  /// The key vault where the encryption key is stored
  final pulumi.Input<EncryptionKeyVaultPropertiesResponse?>? keyVaultProperties,

  /// Status of customer managed encryption key
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        EncryptionKeyVaultPropertiesResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
