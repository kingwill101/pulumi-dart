import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Shopify Service linked service.
class const ShopifyLinkedService({
  /// The API access token that can be used to access Shopify’s data. The token won't expire if it is offline mode.
  final pulumi.Input<dynamic>? accessToken,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the Shopify server. (i.e. mystore.myshopify.com)
  required final pulumi.Input<dynamic> host,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'Shopify'.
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
  /// Typed view of [accessToken].
  pulumi.Output<ShopifyLinkedServiceAccessTokenUnion?>? get accessTokenValue =>
      switch (accessToken) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ShopifyLinkedServiceAccessTokenUnion?>(
            input,
            (value) => value == null
                ? null
                : ShopifyLinkedServiceAccessTokenUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'host': host,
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
      'type': type,
      'useEncryptedEndpoints': ?useEncryptedEndpoints,
      'useHostVerification': ?useHostVerification,
      'usePeerVerification': ?usePeerVerification,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        (value) => value,
      ),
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
      host: pulumi.decodeInput(map['host'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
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
sealed class ShopifyLinkedServiceAccessTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ShopifyLinkedServiceAccessTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      ShopifyLinkedServiceAccessTokenUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => ShopifyLinkedServiceAccessTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ShopifyLinkedServiceAccessTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ShopifyLinkedServiceAccessTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ShopifyLinkedServiceAccessTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ShopifyLinkedServiceAccessTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ShopifyLinkedServiceAccessTokenUnion discriminator',
    ),
  };
}

final class const ShopifyLinkedServiceAccessTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ShopifyLinkedServiceAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ShopifyLinkedServiceAccessTokenUnionAsSecureString(
  final SecureString value,
) extends ShopifyLinkedServiceAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
