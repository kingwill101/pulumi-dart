// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_for_cmk.dart';
import 'key_vault_properties.dart';

class const EncryptionProperty({
  /// The byok cosmosdb account that customer brings to store customer's data
  /// with encryption
  final pulumi.Input<String?>? cosmosDbResourceId,

  /// Identity to be used with the keyVault
  final pulumi.Input<IdentityForCmk?>? identity,

  /// KeyVault details to do the encryption
  required final pulumi.Input<KeyVaultProperties> keyVaultProperties,

  /// The byok search account that customer brings to store customer's data
  /// with encryption
  final pulumi.Input<String?>? searchAccountResourceId,

  /// Indicates whether or not the encryption is enabled for the workspace.
  required final pulumi.Input<dynamic> status,

  /// The byok storage account that customer brings to store customer's data
  /// with encryption
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosDbResourceId': ?cosmosDbResourceId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityForCmk,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultProperties':
          pulumi.Input.mapInputValue<KeyVaultProperties, Map<String, dynamic>>(
            keyVaultProperties,
            (value) => value.toMap(),
          ),
      'searchAccountResourceId': ?searchAccountResourceId,
      'status': status,
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosDbResourceId: pulumi.decodeOptionalInput(
        map['cosmosDbResourceId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityForCmk.fromMap,
      ),
      keyVaultProperties: pulumi.decodeObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
      searchAccountResourceId: pulumi.decodeOptionalInput(
        map['searchAccountResourceId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], (value) => value),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
