import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Rest Service linked service.
class const RestServiceLinkedService({
  /// The resource you are requesting authorization to use. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? aadResourceId,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The additional HTTP headers in the request to RESTful API used for authorization. Type: object (or Expression with resultType object).
  final pulumi.Input<dynamic>? authHeaders,

  /// Type of authentication used to connect to the REST service.
  required final pulumi.Input<dynamic> authenticationType,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The client ID associated with your application. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The client secret associated with your application.
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Whether to validate server side SSL certificate when connecting to the endpoint.The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableServerCertificateValidation,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The password used in Basic authentication type.
  final pulumi.Input<dynamic>? password,

  /// The target service or resource to which the access will be requested. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? resource,

  /// The scope of the access required. It describes what kind of access will be requested. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? scope,

  /// The service principal credential type to use in Server-To-Server authentication. 'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// Specify the base64 encoded certificate of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCert,

  /// Specify the password of your certificate if your certificate has a password and you are using AadServicePrincipal authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCertPassword,

  /// The application's client ID used in AadServicePrincipal authentication type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The application's key used in AadServicePrincipal authentication type.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// The tenant information (domain name or tenant ID) used in AadServicePrincipal authentication type under which your application resides. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// The token endpoint of the authorization server to acquire access token. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tokenEndpoint,

  /// Type of linked service.
  /// Expected value is 'RestService'.
  required final pulumi.Input<String> type,

  /// The base URL of the REST service. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// The user name used in Basic authentication type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [clientSecret].
  pulumi.Output<RestServiceLinkedServiceClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<RestServiceLinkedServiceClientSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : RestServiceLinkedServiceClientSecretUnion.fromValue(value),
      ),
  };

  /// Typed view of [password].
  pulumi.Output<RestServiceLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<RestServiceLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : RestServiceLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  /// Typed view of [servicePrincipalEmbeddedCert].
  pulumi.Output<RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion?>?
  get servicePrincipalEmbeddedCertValue => switch (servicePrincipalEmbeddedCert) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion?
      >(
        input,
        (value) => value == null
            ? null
            : RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalEmbeddedCertPassword].
  pulumi.Output<
    RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
  >?
  get servicePrincipalEmbeddedCertPasswordValue =>
      switch (servicePrincipalEmbeddedCertPassword) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
          >(
            input,
            (value) => value == null
                ? null
                : RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<RestServiceLinkedServiceServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<RestServiceLinkedServiceServicePrincipalKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : RestServiceLinkedServiceServicePrincipalKeyUnion.fromValue(
                    value,
                  ),
          ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadResourceId': ?aadResourceId,
      'annotations': ?annotations,
      'authHeaders': ?authHeaders,
      'authenticationType': authenticationType,
      'azureCloudType': ?azureCloudType,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'description': ?description,
      'enableServerCertificateValidation': ?enableServerCertificateValidation,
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
      'password': ?password,
      'resource': ?resource,
      'scope': ?scope,
      'servicePrincipalCredentialType': ?servicePrincipalCredentialType,
      'servicePrincipalEmbeddedCert': ?servicePrincipalEmbeddedCert,
      'servicePrincipalEmbeddedCertPassword':
          ?servicePrincipalEmbeddedCertPassword,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
      'tokenEndpoint': ?tokenEndpoint,
      'type': type,
      'url': url,
      'userName': ?userName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadResourceId: pulumi.decodeOptionalInput(
        map['aadResourceId'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authHeaders: pulumi.decodeOptionalInput(
        map['authHeaders'],
        (value) => value,
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        (value) => value,
      ),
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
      ),
      clientId: pulumi.decodeOptionalInput(map['clientId'], (value) => value),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableServerCertificateValidation: pulumi.decodeOptionalInput(
        map['enableServerCertificateValidation'],
        (value) => value,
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
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      resource: pulumi.decodeOptionalInput(map['resource'], (value) => value),
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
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
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceClientSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      RestServiceLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      RestServiceLinkedServiceClientSecretUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => RestServiceLinkedServiceClientSecretUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceClientSecretUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends RestServiceLinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceClientSecretUnionAsSecureString(
  final SecureString value,
) extends RestServiceLinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      RestServiceLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => RestServiceLinkedServicePasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => RestServiceLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends RestServiceLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends RestServiceLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion item => item,
    AzureKeyVaultSecretReference item =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
  final SecureString value,
) extends RestServiceLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion item =>
      item,
    AzureKeyVaultSecretReference item =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
  final SecureString value,
) extends RestServiceLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      RestServiceLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      RestServiceLinkedServiceServicePrincipalKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends RestServiceLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends RestServiceLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
