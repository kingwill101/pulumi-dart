// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_reference.dart';

/// Sql always encrypted properties.
class const SqlAlwaysEncryptedProperties({
  /// Sql always encrypted AKV authentication type. Type: string.
  required final pulumi.Input<dynamic> alwaysEncryptedAkvAuthType,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

  /// The client ID of the application in Azure Active Directory used for Azure Key Vault authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate against Azure Key Vault.
  final pulumi.Input<dynamic>? servicePrincipalKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysEncryptedAkvAuthType': alwaysEncryptedAkvAuthType,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysEncryptedAkvAuthType: pulumi.decodeInput(
        map['alwaysEncryptedAkvAuthType'],
        (value) => value,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReference.fromMap,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
    );
  }
}
