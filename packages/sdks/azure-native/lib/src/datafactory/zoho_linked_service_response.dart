import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Zoho server linked service.
class const ZohoLinkedServiceResponse({
  /// The access token for Zoho authentication.
  final pulumi.Input<dynamic>? accessToken,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Properties used to connect to Zoho. It is mutually exclusive with any other properties in the linked service. Type: object.
  final pulumi.Input<dynamic>? connectionProperties,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the Zoho server. (i.e. crm.zoho.com/crm/private)
  final pulumi.Input<dynamic>? endpoint,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'Zoho'.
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
  pulumi.Output<ZohoLinkedServiceResponseAccessTokenUnion?>?
  get accessTokenValue => switch (accessToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ZohoLinkedServiceResponseAccessTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : ZohoLinkedServiceResponseAccessTokenUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionProperties': ?connectionProperties,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'endpoint': ?endpoint,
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
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(map['endpoint'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class ZohoLinkedServiceResponseAccessTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ZohoLinkedServiceResponseAccessTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      ZohoLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      ZohoLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ZohoLinkedServiceResponseAccessTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ZohoLinkedServiceResponseAccessTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ZohoLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      ZohoLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ZohoLinkedServiceResponseAccessTokenUnion discriminator',
    ),
  };
}

final class const ZohoLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends ZohoLinkedServiceResponseAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ZohoLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends ZohoLinkedServiceResponseAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
