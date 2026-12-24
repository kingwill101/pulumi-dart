// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Create keyVault contract details.
class const KeyVaultContractCreateProperties({
  /// Null for SystemAssignedIdentity or Client Id for UserAssignedIdentity , which will be used to access key vault secret.
  final pulumi.Input<String?>? identityClientId,

  /// Key vault secret identifier for fetching secret. Providing a versioned secret will prevent auto-refresh. This requires API Management service to be configured with aka.ms/apimmsi
  final pulumi.Input<String?>? secretIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'secretIdentifier': ?secretIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      secretIdentifier: pulumi.decodeOptionalInput(
        map['secretIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
