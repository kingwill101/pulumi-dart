import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Amazon Marketplace Web Service linked service.
class const AmazonMWSLinkedService({
  /// The access key id used to access data.
  required final pulumi.Input<dynamic> accessKeyId,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the Amazon MWS server, (i.e. mws.amazonservices.com)
  required final pulumi.Input<dynamic> endpoint,

  /// The Amazon Marketplace ID you want to retrieve data from. To retrieve data from multiple Marketplace IDs, separate them with a comma (,). (i.e. A2EUQ1WTGCTBG2)
  required final pulumi.Input<dynamic> marketplaceID,

  /// The Amazon MWS authentication token.
  final pulumi.Input<dynamic>? mwsAuthToken,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The secret key used to access data.
  final pulumi.Input<dynamic>? secretKey,

  /// The Amazon seller ID.
  required final pulumi.Input<dynamic> sellerID,

  /// Type of linked service.
  /// Expected value is 'AmazonMWS'.
  required final pulumi.Input<String> type,

  /// Specifies whether the data source endpoints are encrypted using HTTPS. The default value is true.
  final pulumi.Input<dynamic>? useEncryptedEndpoints,

  /// Specifies whether to require the host name in the server's certificate to match the host name of the server when connecting over SSL. The default value is true.
  final pulumi.Input<dynamic>? useHostVerification,

  /// Specifies whether to verify the identity of the server when connecting over SSL. The default value is true.
  final pulumi.Input<dynamic>? usePeerVerification,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [mwsAuthToken].
  pulumi.Output<AmazonMWSLinkedServiceMwsAuthTokenUnion?>?
  get mwsAuthTokenValue => switch (mwsAuthToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AmazonMWSLinkedServiceMwsAuthTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : AmazonMWSLinkedServiceMwsAuthTokenUnion.fromValue(value),
      ),
  };

  /// Typed view of [secretKey].
  pulumi.Output<AmazonMWSLinkedServiceSecretKeyUnion?>? get secretKeyValue =>
      switch (secretKey) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<AmazonMWSLinkedServiceSecretKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : AmazonMWSLinkedServiceSecretKeyUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'endpoint': endpoint,
      'marketplaceID': marketplaceID,
      'mwsAuthToken': ?mwsAuthToken,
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
      'secretKey': ?secretKey,
      'sellerID': sellerID,
      'type': type,
      'useEncryptedEndpoints': ?useEncryptedEndpoints,
      'useHostVerification': ?useHostVerification,
      'usePeerVerification': ?usePeerVerification,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], (value) => value),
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
      endpoint: pulumi.decodeInput(map['endpoint'], (value) => value),
      marketplaceID: pulumi.decodeInput(map['marketplaceID'], (value) => value),
      mwsAuthToken: pulumi.decodeOptionalInput(
        map['mwsAuthToken'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      secretKey: pulumi.decodeOptionalInput(map['secretKey'], (value) => value),
      sellerID: pulumi.decodeInput(map['sellerID'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useEncryptedEndpoints: pulumi.decodeOptionalInput(
        map['useEncryptedEndpoints'],
        (value) => value,
      ),
      useHostVerification: pulumi.decodeOptionalInput(
        map['useHostVerification'],
        (value) => value,
      ),
      usePeerVerification: pulumi.decodeOptionalInput(
        map['usePeerVerification'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonMWSLinkedServiceMwsAuthTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonMWSLinkedServiceMwsAuthTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      AmazonMWSLinkedServiceMwsAuthTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => AmazonMWSLinkedServiceMwsAuthTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AmazonMWSLinkedServiceMwsAuthTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonMWSLinkedServiceMwsAuthTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonMWSLinkedServiceMwsAuthTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AmazonMWSLinkedServiceMwsAuthTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AmazonMWSLinkedServiceMwsAuthTokenUnion discriminator',
    ),
  };
}

final class const AmazonMWSLinkedServiceMwsAuthTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AmazonMWSLinkedServiceMwsAuthTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonMWSLinkedServiceMwsAuthTokenUnionAsSecureString(
  final SecureString value,
) extends AmazonMWSLinkedServiceMwsAuthTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonMWSLinkedServiceSecretKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonMWSLinkedServiceSecretKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AmazonMWSLinkedServiceSecretKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => AmazonMWSLinkedServiceSecretKeyUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AmazonMWSLinkedServiceSecretKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonMWSLinkedServiceSecretKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonMWSLinkedServiceSecretKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AmazonMWSLinkedServiceSecretKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AmazonMWSLinkedServiceSecretKeyUnion discriminator',
    ),
  };
}

final class const AmazonMWSLinkedServiceSecretKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AmazonMWSLinkedServiceSecretKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonMWSLinkedServiceSecretKeyUnionAsSecureString(
  final SecureString value,
) extends AmazonMWSLinkedServiceSecretKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
