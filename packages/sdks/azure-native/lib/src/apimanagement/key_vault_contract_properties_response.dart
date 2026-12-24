// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_last_access_status_contract_properties_response.dart';

/// KeyVault contract details.
class const KeyVaultContractPropertiesResponse({
  /// Null for SystemAssignedIdentity or Client Id for UserAssignedIdentity , which will be used to access key vault secret.
  final pulumi.Input<String?>? identityClientId,

  /// Last time sync and refresh status of secret from key vault.
  final pulumi.Input<KeyVaultLastAccessStatusContractPropertiesResponse?>?
  lastStatus,

  /// Key vault secret identifier for fetching secret. Providing a versioned secret will prevent auto-refresh. This requires API Management service to be configured with aka.ms/apimmsi
  final pulumi.Input<String?>? secretIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'lastStatus':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultLastAccessStatusContractPropertiesResponse,
            Map<String, dynamic>
          >(lastStatus, (value) => value.toMap()),
      'secretIdentifier': ?secretIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      lastStatus: pulumi.decodeOptionalObjectInput(
        map['lastStatus'],
        KeyVaultLastAccessStatusContractPropertiesResponse.fromMap,
      ),
      secretIdentifier: pulumi.decodeOptionalInput(
        map['secretIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
