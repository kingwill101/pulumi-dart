import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Google AdWords service linked service.
class const GoogleAdWordsLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The OAuth 2.0 authentication mechanism used for authentication. ServiceAuthentication can only be used on self-hosted IR.
  final pulumi.Input<String?>? authenticationType,

  /// The Client customer ID of the AdWords account that you want to fetch report data for. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientCustomerID,

  /// The client id of the google application used to acquire the refresh token. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The client secret of the google application used to acquire the refresh token.
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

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
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<GoogleAdWordsLinkedServiceResponseClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GoogleAdWordsLinkedServiceResponseClientSecretUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServiceResponseClientSecretUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [developerToken].
  pulumi.Output<GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion?>?
  get developerTokenValue => switch (developerToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [privateKey].
  pulumi.Output<GoogleAdWordsLinkedServiceResponsePrivateKeyUnion?>?
  get privateKeyValue => switch (privateKey) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<GoogleAdWordsLinkedServiceResponsePrivateKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : GoogleAdWordsLinkedServiceResponsePrivateKeyUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [refreshToken].
  pulumi.Output<GoogleAdWordsLinkedServiceResponseRefreshTokenUnion?>?
  get refreshTokenValue => switch (refreshToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GoogleAdWordsLinkedServiceResponseRefreshTokenUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GoogleAdWordsLinkedServiceResponseRefreshTokenUnion.fromValue(
                value,
              ),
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
            IntegrationRuntimeReferenceResponse,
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
        pulumi.decodeString,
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
        IntegrationRuntimeReferenceResponse.fromMap,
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
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class GoogleAdWordsLinkedServiceResponseClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceResponseClientSecretUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleAdWordsLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleAdWordsLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceResponseClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceResponseClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleAdWordsLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceResponseClientSecretUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleAdWordsLinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceResponseClientSecretUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleAdWordsLinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleAdWordsLinkedServiceResponseDeveloperTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleAdWordsLinkedServiceResponseDeveloperTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceResponseDeveloperTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleAdWordsLinkedServiceResponseDeveloperTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceResponseDeveloperTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceResponseDeveloperTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleAdWordsLinkedServiceResponseDeveloperTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleAdWordsLinkedServiceResponsePrivateKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceResponsePrivateKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleAdWordsLinkedServiceResponsePrivateKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleAdWordsLinkedServiceResponsePrivateKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceResponsePrivateKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceResponsePrivateKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceResponsePrivateKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleAdWordsLinkedServiceResponsePrivateKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceResponsePrivateKeyUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceResponsePrivateKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleAdWordsLinkedServiceResponsePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceResponsePrivateKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleAdWordsLinkedServiceResponsePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleAdWordsLinkedServiceResponseRefreshTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleAdWordsLinkedServiceResponseRefreshTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleAdWordsLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleAdWordsLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleAdWordsLinkedServiceResponseRefreshTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleAdWordsLinkedServiceResponseRefreshTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleAdWordsLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleAdWordsLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleAdWordsLinkedServiceResponseRefreshTokenUnion discriminator',
    ),
  };
}

final class const GoogleAdWordsLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleAdWordsLinkedServiceResponseRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleAdWordsLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleAdWordsLinkedServiceResponseRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
