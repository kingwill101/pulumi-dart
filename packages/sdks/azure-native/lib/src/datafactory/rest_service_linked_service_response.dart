import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Rest Service linked service.
class const RestServiceLinkedServiceResponse({
  /// The resource you are requesting authorization to use. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? aadResourceId,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The additional HTTP headers in the request to RESTful API used for authorization. Type: object (or Expression with resultType object).
  final pulumi.Input<dynamic>? authHeaders,

  /// Type of authentication used to connect to the REST service.
  required final pulumi.Input<String> authenticationType,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The client ID associated with your application. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The client secret associated with your application.
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Whether to validate server side SSL certificate when connecting to the endpoint.The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableServerCertificateValidation,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<RestServiceLinkedServiceResponseClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<RestServiceLinkedServiceResponseClientSecretUnion?>(
            input,
            (value) => value == null
                ? null
                : RestServiceLinkedServiceResponseClientSecretUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [password].
  pulumi.Output<RestServiceLinkedServiceResponsePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<RestServiceLinkedServiceResponsePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : RestServiceLinkedServiceResponsePasswordUnion.fromValue(value),
      ),
  };

  /// Typed view of [servicePrincipalEmbeddedCert].
  pulumi.Output<
    RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion?
  >?
  get servicePrincipalEmbeddedCertValue => switch (servicePrincipalEmbeddedCert) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion?
      >(
        input,
        (value) => value == null
            ? null
            : RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalEmbeddedCertPassword].
  pulumi.Output<
    RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion?
  >?
  get servicePrincipalEmbeddedCertPasswordValue =>
      switch (servicePrincipalEmbeddedCertPassword) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion?
          >(
            input,
            (value) => value == null
                ? null
                : RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<RestServiceLinkedServiceResponseServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        RestServiceLinkedServiceResponseServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : RestServiceLinkedServiceResponseServicePrincipalKeyUnion.fromValue(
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
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'description': ?description,
      'enableServerCertificateValidation': ?enableServerCertificateValidation,
      'encryptedCredential': ?encryptedCredential,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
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
        pulumi.decodeString,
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
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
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
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class RestServiceLinkedServiceResponseClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceResponseClientSecretUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      RestServiceLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      RestServiceLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceResponseClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceResponseClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceResponseClientSecretUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends RestServiceLinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends RestServiceLinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      RestServiceLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      RestServiceLinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends RestServiceLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends RestServiceLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion item =>
      item,
    AzureKeyVaultSecretReferenceResponse item =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion
    item =>
      item,
    AzureKeyVaultSecretReferenceResponse item =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends
    RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends
    RestServiceLinkedServiceResponseServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RestServiceLinkedServiceResponseServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestServiceLinkedServiceResponseServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      RestServiceLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      RestServiceLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RestServiceLinkedServiceResponseServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestServiceLinkedServiceResponseServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      RestServiceLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      RestServiceLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RestServiceLinkedServiceResponseServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const RestServiceLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends RestServiceLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const RestServiceLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends RestServiceLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
