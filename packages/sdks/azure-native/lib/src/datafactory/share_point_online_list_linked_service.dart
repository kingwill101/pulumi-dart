import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// SharePoint Online List linked service.
class const SharePointOnlineListLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The service principal credential type to use in Server-To-Server authentication. 'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// Specify the base64 encoded certificate of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCert,

  /// Specify the password of your certificate if your certificate has a password and you are using AadServicePrincipal authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCertPassword,

  /// The application (client) ID of your application registered in Azure Active Directory. Make sure to grant SharePoint site permission to this application. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> servicePrincipalId,

  /// The client secret of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// The URL of the SharePoint Online site. For example, https://contoso.sharepoint.com/sites/siteName. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> siteUrl,

  /// The tenant ID under which your application resides. You can find it from Azure portal Active Directory overview page. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> tenantId,

  /// Type of linked service.
  /// Expected value is 'SharePointOnlineList'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [servicePrincipalEmbeddedCert].
  pulumi.Output<
    SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion?
  >?
  get servicePrincipalEmbeddedCertValue => switch (servicePrincipalEmbeddedCert) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalEmbeddedCertPassword].
  pulumi.Output<
    SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
  >?
  get servicePrincipalEmbeddedCertPasswordValue =>
      switch (servicePrincipalEmbeddedCertPassword) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
          >(
            input,
            (value) => value == null
                ? null
                : SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<SharePointOnlineListLinkedServiceServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SharePointOnlineListLinkedServiceServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SharePointOnlineListLinkedServiceServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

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
      'servicePrincipalKey': ?servicePrincipalKey,
      'siteUrl': siteUrl,
      'tenantId': tenantId,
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
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      siteUrl: pulumi.decodeInput(map['siteUrl'], (value) => value),
      tenantId: pulumi.decodeInput(map['tenantId'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion item =>
      item,
    AzureKeyVaultSecretReference item =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion discriminator',
    ),
  };
}

final class const SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
  final SecureString value,
) extends SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    item =>
      item,
    AzureKeyVaultSecretReference item =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion discriminator',
    ),
  };
}

final class const SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends
    SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
  final SecureString value,
) extends
    SharePointOnlineListLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SharePointOnlineListLinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SharePointOnlineListLinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      SharePointOnlineListLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SharePointOnlineListLinkedServiceServicePrincipalKeyUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SharePointOnlineListLinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SharePointOnlineListLinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SharePointOnlineListLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SharePointOnlineListLinkedServiceServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SharePointOnlineListLinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const SharePointOnlineListLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SharePointOnlineListLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SharePointOnlineListLinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends SharePointOnlineListLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
