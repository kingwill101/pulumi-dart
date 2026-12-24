import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Google BigQuery service linked service.
class const GoogleBigQueryLinkedServiceResponse({
  /// A comma-separated list of public BigQuery projects to access. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? additionalProjects,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The OAuth 2.0 authentication mechanism used for authentication. ServiceAuthentication can only be used on self-hosted IR.
  required final pulumi.Input<String> authenticationType,

  /// The client id of the google application used to acquire the refresh token. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The client secret of the google application used to acquire the refresh token.
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The service account email ID that is used for ServiceAuthentication and can only be used on self-hosted IR. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? email,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The full path to the .p12 key file that is used to authenticate the service account email address and can only be used on self-hosted IR. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? keyFilePath,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The default BigQuery project to query against. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> project,

  /// The refresh token obtained from Google for authorizing access to BigQuery for UserAuthentication.
  final pulumi.Input<dynamic>? refreshToken,

  /// Whether to request access to Google Drive. Allowing Google Drive access enables support for federated tables that combine BigQuery data with data from Google Drive. The default value is false. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? requestGoogleDriveScope,

  /// The full path of the .pem file containing trusted CA certificates for verifying the server when connecting over SSL. This property can only be set when using SSL on self-hosted IR. The default value is the cacerts.pem file installed with the IR. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? trustedCertPath,

  /// Type of linked service.
  /// Expected value is 'GoogleBigQuery'.
  required final pulumi.Input<String> type,

  /// Specifies whether to use a CA certificate from the system trust store or from a specified PEM file. The default value is false.Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useSystemTrustStore,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [clientSecret].
  pulumi.Output<GoogleBigQueryLinkedServiceResponseClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GoogleBigQueryLinkedServiceResponseClientSecretUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GoogleBigQueryLinkedServiceResponseClientSecretUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [refreshToken].
  pulumi.Output<GoogleBigQueryLinkedServiceResponseRefreshTokenUnion?>?
  get refreshTokenValue => switch (refreshToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GoogleBigQueryLinkedServiceResponseRefreshTokenUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GoogleBigQueryLinkedServiceResponseRefreshTokenUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProjects': ?additionalProjects,
      'annotations': ?annotations,
      'authenticationType': authenticationType,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'email': ?email,
      'encryptedCredential': ?encryptedCredential,
      'keyFilePath': ?keyFilePath,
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
      'project': project,
      'refreshToken': ?refreshToken,
      'requestGoogleDriveScope': ?requestGoogleDriveScope,
      'trustedCertPath': ?trustedCertPath,
      'type': type,
      'useSystemTrustStore': ?useSystemTrustStore,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProjects: pulumi.decodeOptionalInput(
        map['additionalProjects'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      keyFilePath: pulumi.decodeOptionalInput(
        map['keyFilePath'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      project: pulumi.decodeInput(map['project'], (value) => value),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        (value) => value,
      ),
      requestGoogleDriveScope: pulumi.decodeOptionalInput(
        map['requestGoogleDriveScope'],
        (value) => value,
      ),
      trustedCertPath: pulumi.decodeOptionalInput(
        map['trustedCertPath'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useSystemTrustStore: pulumi.decodeOptionalInput(
        map['useSystemTrustStore'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleBigQueryLinkedServiceResponseClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleBigQueryLinkedServiceResponseClientSecretUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleBigQueryLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleBigQueryLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleBigQueryLinkedServiceResponseClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleBigQueryLinkedServiceResponseClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleBigQueryLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleBigQueryLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleBigQueryLinkedServiceResponseClientSecretUnion discriminator',
    ),
  };
}

final class const GoogleBigQueryLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleBigQueryLinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleBigQueryLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleBigQueryLinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleBigQueryLinkedServiceResponseRefreshTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleBigQueryLinkedServiceResponseRefreshTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleBigQueryLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleBigQueryLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleBigQueryLinkedServiceResponseRefreshTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleBigQueryLinkedServiceResponseRefreshTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleBigQueryLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleBigQueryLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleBigQueryLinkedServiceResponseRefreshTokenUnion discriminator',
    ),
  };
}

final class const GoogleBigQueryLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleBigQueryLinkedServiceResponseRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleBigQueryLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleBigQueryLinkedServiceResponseRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
