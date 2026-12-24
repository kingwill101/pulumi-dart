import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Google AdWords service linked service.
class const GoogleAdWordsLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The OAuth 2.0 authentication mechanism used for authentication. ServiceAuthentication can only be used on self-hosted IR.
  final pulumi.Input<dynamic>? authenticationType,

  /// The Client customer ID of the AdWords account that you want to fetch report data for. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientCustomerID,

  /// The client id of the google application used to acquire the refresh token. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The client secret of the google application used to acquire the refresh token.
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// (Deprecated) Properties used to connect to GoogleAds. It is mutually exclusive with any other properties in the linked service. Type: object.
  final pulumi.Input<dynamic>? connectionProperties,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The developer token associated with the manager account that you use to grant access to the AdWords API.
  final pulumi.Input<dynamic>? developerToken,

  /// The service account email ID that is used for ServiceAuthentication and can only be used on self-hosted IR. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? email,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The Google Ads API major version such as v14. The supported major versions could be found on https://developers.google.com/google-ads/api/docs/release-notes. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? googleAdsApiVersion,

  /// (Deprecated) The full path to the .p12 key file that is used to authenticate the service account email address and can only be used on self-hosted IR. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? keyFilePath,

  /// The customer ID of the Google Ads Manager account through which you want to fetch report data of specific Customer. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? loginCustomerID,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The private key that is used to authenticate the service account email address and can only be used on self-hosted IR.
  final pulumi.Input<dynamic>? privateKey,

  /// The refresh token obtained from Google for authorizing access to AdWords for UserAuthentication.
  final pulumi.Input<dynamic>? refreshToken,

  /// Specifies whether to use the legacy data type mappings, which maps float, int32 and int64 from Google to string. Do not set this to true unless you want to keep backward compatibility with legacy driver's data type mappings. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? supportLegacyDataTypes,

  /// (Deprecated) The full path of the .pem file containing trusted CA certificates for verifying the server when connecting over SSL. This property can only be set when using SSL on self-hosted IR. The default value is the cacerts.pem file installed with the IR. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? trustedCertPath,

  /// Type of linked service.
  /// Expected value is 'GoogleAdWords'.
  required final pulumi.Input<String> type,

  /// (Deprecated) Specifies whether to use a CA certificate from the system trust store or from a specified PEM file. The default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useSystemTrustStore,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [clientSecret].
  pulumi.Output<GoogleAdWordsLinkedServiceClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GoogleAdWordsLinkedServiceClientSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServiceClientSecretUnion.fromValue(value),
      ),
  };

  /// Typed view of [developerToken].
  pulumi.Output<GoogleAdWordsLinkedServiceDeveloperTokenUnion?>?
  get developerTokenValue => switch (developerToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GoogleAdWordsLinkedServiceDeveloperTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServiceDeveloperTokenUnion.fromValue(value),
      ),
  };

  /// Typed view of [privateKey].
  pulumi.Output<GoogleAdWordsLinkedServicePrivateKeyUnion?>?
  get privateKeyValue => switch (privateKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GoogleAdWordsLinkedServicePrivateKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServicePrivateKeyUnion.fromValue(value),
      ),
  };

  /// Typed view of [refreshToken].
  pulumi.Output<GoogleAdWordsLinkedServiceRefreshTokenUnion?>?
  get refreshTokenValue => switch (refreshToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GoogleAdWordsLinkedServiceRefreshTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServiceRefreshTokenUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'clientCustomerID': ?clientCustomerID,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionProperties': ?connectionProperties,
      'description': ?description,
      'developerToken': ?developerToken,
      'email': ?email,
      'encryptedCredential': ?encryptedCredential,
      'googleAdsApiVersion': ?googleAdsApiVersion,
      'keyFilePath': ?keyFilePath,
      'loginCustomerID': ?loginCustomerID,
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
      'privateKey': ?privateKey,
      'refreshToken': ?refreshToken,
      'supportLegacyDataTypes': ?supportLegacyDataTypes,
      'trustedCertPath': ?trustedCertPath,
      'type': type,
      'useSystemTrustStore': ?useSystemTrustStore,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        (value) => value,
      ),
      clientCustomerID: pulumi.decodeOptionalInput(
        map['clientCustomerID'],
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
      connectionProperties: pulumi.decodeOptionalInput(
        map['connectionProperties'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      developerToken: pulumi.decodeOptionalInput(
        map['developerToken'],
        (value) => value,
      ),
      email: pulumi.decodeOptionalInput(map['email'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      googleAdsApiVersion: pulumi.decodeOptionalInput(
        map['googleAdsApiVersion'],
        (value) => value,
      ),
      keyFilePath: pulumi.decodeOptionalInput(
        map['keyFilePath'],
        (value) => value,
      ),
      loginCustomerID: pulumi.decodeOptionalInput(
        map['loginCustomerID'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        (value) => value,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        (value) => value,
      ),
      supportLegacyDataTypes: pulumi.decodeOptionalInput(
        map['supportLegacyDataTypes'],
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
sealed class GoogleAdWordsLinkedServiceClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceClientSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleAdWordsLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleAdWordsLinkedServiceClientSecretUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => GoogleAdWordsLinkedServiceClientSecretUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceClientSecretUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleAdWordsLinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceClientSecretUnionAsSecureString(
  final SecureString value,
) extends GoogleAdWordsLinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleAdWordsLinkedServiceDeveloperTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceDeveloperTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleAdWordsLinkedServiceDeveloperTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleAdWordsLinkedServiceDeveloperTokenUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceDeveloperTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceDeveloperTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceDeveloperTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      GoogleAdWordsLinkedServiceDeveloperTokenUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceDeveloperTokenUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceDeveloperTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleAdWordsLinkedServiceDeveloperTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceDeveloperTokenUnionAsSecureString(
  final SecureString value,
) extends GoogleAdWordsLinkedServiceDeveloperTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleAdWordsLinkedServicePrivateKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServicePrivateKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleAdWordsLinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleAdWordsLinkedServicePrivateKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServicePrivateKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServicePrivateKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => GoogleAdWordsLinkedServicePrivateKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServicePrivateKeyUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleAdWordsLinkedServicePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServicePrivateKeyUnionAsSecureString(
  final SecureString value,
) extends GoogleAdWordsLinkedServicePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleAdWordsLinkedServiceRefreshTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceRefreshTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleAdWordsLinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleAdWordsLinkedServiceRefreshTokenUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceRefreshTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceRefreshTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => GoogleAdWordsLinkedServiceRefreshTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceRefreshTokenUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleAdWordsLinkedServiceRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceRefreshTokenUnionAsSecureString(
  final SecureString value,
) extends GoogleAdWordsLinkedServiceRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
