import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Office365 linked service.
class const Office365LinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Azure tenant ID to which the Office 365 account belongs. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> office365TenantId,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The service principal credential type for authentication.'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. If not specified, 'ServicePrincipalKey' is in use. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// Specify the base64 encoded certificate of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCert,

  /// Specify the password of your certificate if your certificate has a password and you are using AadServicePrincipal authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCertPassword,

  /// Specify the application's client ID. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> servicePrincipalId,

  /// Specify the application's key.
  required final pulumi.Input<dynamic> servicePrincipalKey,

  /// Specify the tenant information under which your Azure AD web application resides. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> servicePrincipalTenantId,

  /// Type of linked service.
  /// Expected value is 'Office365'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [servicePrincipalEmbeddedCert].
  pulumi.Output<Office365LinkedServiceServicePrincipalEmbeddedCertUnion?>?
  get servicePrincipalEmbeddedCertValue => switch (servicePrincipalEmbeddedCert) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        Office365LinkedServiceServicePrincipalEmbeddedCertUnion?
      >(
        input,
        (value) => value == null
            ? null
            : Office365LinkedServiceServicePrincipalEmbeddedCertUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalEmbeddedCertPassword].
  pulumi.Output<
    Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
  >?
  get servicePrincipalEmbeddedCertPasswordValue =>
      switch (servicePrincipalEmbeddedCertPassword) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
          >(
            input,
            (value) => value == null
                ? null
                : Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<Office365LinkedServiceServicePrincipalKeyUnion>
  get servicePrincipalKeyValue =>
      pulumi.decodeUnionInput<Office365LinkedServiceServicePrincipalKeyUnion>(
        servicePrincipalKey,
        Office365LinkedServiceServicePrincipalKeyUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'office365TenantId': office365TenantId,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePrincipalCredentialType': ?servicePrincipalCredentialType,
      'servicePrincipalEmbeddedCert': ?servicePrincipalEmbeddedCert,
      'servicePrincipalEmbeddedCertPassword':
          ?servicePrincipalEmbeddedCertPassword,
      'servicePrincipalId': servicePrincipalId,
      'servicePrincipalKey': servicePrincipalKey,
      'servicePrincipalTenantId': servicePrincipalTenantId,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      office365TenantId: pulumi.decodeInput(
        map['office365TenantId'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      servicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['servicePrincipalCredentialType'],
        (value) => value,
      ),
      servicePrincipalEmbeddedCert: pulumi.decodeOptionalInput(
        map['servicePrincipalEmbeddedCert'],
        (value) => value,
      ),
      servicePrincipalEmbeddedCertPassword: pulumi.decodeOptionalInput(
        map['servicePrincipalEmbeddedCertPassword'],
        (value) => value,
      ),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      servicePrincipalTenantId: pulumi.decodeInput(
        map['servicePrincipalTenantId'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class Office365LinkedServiceServicePrincipalEmbeddedCertUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    Office365LinkedServiceServicePrincipalEmbeddedCertUnion item => item,
    AzureKeyVaultSecretReference item =>
      Office365LinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      Office365LinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      Office365LinkedServiceServicePrincipalEmbeddedCertUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid Office365LinkedServiceServicePrincipalEmbeddedCertUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      Office365LinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      Office365LinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown Office365LinkedServiceServicePrincipalEmbeddedCertUnion discriminator',
    ),
  };
}

final class const Office365LinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends Office365LinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const Office365LinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
  final SecureString value,
) extends Office365LinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion item =>
      item,
    AzureKeyVaultSecretReference item =>
      Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion discriminator',
    ),
  };
}

final class const Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
  final SecureString value,
) extends Office365LinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class Office365LinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    Office365LinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      Office365LinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      Office365LinkedServiceServicePrincipalKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      Office365LinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid Office365LinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      Office365LinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      Office365LinkedServiceServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown Office365LinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const Office365LinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends Office365LinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const Office365LinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends Office365LinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
