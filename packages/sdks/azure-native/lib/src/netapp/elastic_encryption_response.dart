// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_encryption_identity_response.dart';
import 'elastic_key_vault_properties_response.dart';

/// Encryption settings
class const ElasticEncryptionResponse({
  /// Identity used to authenticate to KeyVault. Applicable if keySource is 'Microsoft.KeyVault'.
  final pulumi.Input<ElasticEncryptionIdentityResponse?>? identity,

  /// The encryption keySource (provider). Possible values (case-insensitive): Microsoft.NetApp, Microsoft.KeyVault
  final pulumi.Input<String?>? keySource,

  /// Properties provided by KeyVault. Applicable if keySource is 'Microsoft.KeyVault'.
  final pulumi.Input<ElasticKeyVaultPropertiesResponse?>? keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticEncryptionIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keySource': ?keySource,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ElasticEncryptionIdentityResponse.fromMap,
      ),
      keySource: pulumi.decodeOptionalInput(
        map['keySource'],
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        ElasticKeyVaultPropertiesResponse.fromMap,
      ),
    );
  }
}
