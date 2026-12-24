import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'secure_string_response.dart';

/// Sql always encrypted properties.
class const SqlAlwaysEncryptedPropertiesResponse({
  /// Sql always encrypted AKV authentication type. Type: string.
  required final pulumi.Input<String> alwaysEncryptedAkvAuthType,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// The client ID of the application in Azure Active Directory used for Azure Key Vault authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate against Azure Key Vault.
  final pulumi.Input<dynamic>? servicePrincipalKey,
}) {
  /// Typed view of [servicePrincipalKey].
  pulumi.Output<SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysEncryptedAkvAuthType': alwaysEncryptedAkvAuthType,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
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
        pulumi.decodeString,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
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

/// Typed variants selected by the 'type' wire property.
sealed class SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SqlAlwaysEncryptedPropertiesResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
