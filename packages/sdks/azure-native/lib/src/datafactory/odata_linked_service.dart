import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Open Data Protocol (OData) linked service.
class const ODataLinkedService({
  /// Specify the resource you are requesting authorization to use Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? aadResourceId,

  /// Specify the credential type (key or cert) is used for service principal.
  final pulumi.Input<dynamic>? aadServicePrincipalCredentialType,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The additional HTTP headers in the request to RESTful API used for authorization. Type: key value pairs (value should be string type).
  final pulumi.Input<dynamic>? authHeaders,

  /// Type of authentication used to connect to the OData service.
  final pulumi.Input<dynamic>? authenticationType,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Password of the OData service.
  final pulumi.Input<dynamic>? password,

  /// Specify the base64 encoded certificate of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCert,

  /// Specify the password of your certificate if your certificate has a password and you are using AadServicePrincipal authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCertPassword,

  /// Specify the application id of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// Specify the secret of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// Specify the tenant information (domain name or tenant ID) under which your application resides. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// Type of linked service.
  /// Expected value is 'OData'.
  required final pulumi.Input<String> type,

  /// The URL of the OData service endpoint. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// User name of the OData service. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<ODataLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ODataLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : ODataLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  /// Typed view of [servicePrincipalEmbeddedCert].
  pulumi.Output<ODataLinkedServiceServicePrincipalEmbeddedCertUnion?>?
  get servicePrincipalEmbeddedCertValue =>
      switch (servicePrincipalEmbeddedCert) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            ODataLinkedServiceServicePrincipalEmbeddedCertUnion?
          >(
            input,
            (value) => value == null
                ? null
                : ODataLinkedServiceServicePrincipalEmbeddedCertUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalEmbeddedCertPassword].
  pulumi.Output<ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?>?
  get servicePrincipalEmbeddedCertPasswordValue =>
      switch (servicePrincipalEmbeddedCertPassword) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
          >(
            input,
            (value) => value == null
                ? null
                : ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<ODataLinkedServiceServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ODataLinkedServiceServicePrincipalKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : ODataLinkedServiceServicePrincipalKeyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadResourceId': ?aadResourceId,
      'aadServicePrincipalCredentialType': ?aadServicePrincipalCredentialType,
      'annotations': ?annotations,
      'authHeaders': ?authHeaders,
      'authenticationType': ?authenticationType,
      'azureCloudType': ?azureCloudType,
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
      'password': ?password,
      'servicePrincipalEmbeddedCert': ?servicePrincipalEmbeddedCert,
      'servicePrincipalEmbeddedCertPassword':
          ?servicePrincipalEmbeddedCertPassword,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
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
      aadServicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['aadServicePrincipalCredentialType'],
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
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        (value) => value,
      ),
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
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
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ODataLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ODataLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      ODataLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => ODataLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      ODataLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException('Invalid ODataLinkedServicePasswordUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ODataLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ODataLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ODataLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const ODataLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ODataLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ODataLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends ODataLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class ODataLinkedServiceServicePrincipalEmbeddedCertUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ODataLinkedServiceServicePrincipalEmbeddedCertUnion item => item,
    AzureKeyVaultSecretReference item =>
      ODataLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      ODataLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      ODataLinkedServiceServicePrincipalEmbeddedCertUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ODataLinkedServiceServicePrincipalEmbeddedCertUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ODataLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      ODataLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ODataLinkedServiceServicePrincipalEmbeddedCertUnion discriminator',
    ),
  };
}

final class const ODataLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ODataLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ODataLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
  final SecureString value,
) extends ODataLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion discriminator',
    ),
  };
}

final class const ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
  final SecureString value,
) extends ODataLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class ODataLinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ODataLinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      ODataLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      ODataLinkedServiceServicePrincipalKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      ODataLinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ODataLinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ODataLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ODataLinkedServiceServicePrincipalKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ODataLinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const ODataLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ODataLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ODataLinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends ODataLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
