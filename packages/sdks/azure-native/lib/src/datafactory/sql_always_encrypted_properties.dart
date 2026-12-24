import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'secure_string.dart';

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
  /// Typed view of [servicePrincipalKey].
  pulumi.Output<SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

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

/// Typed variants selected by the 'type' wire property.
sealed class SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends SqlAlwaysEncryptedPropertiesServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
