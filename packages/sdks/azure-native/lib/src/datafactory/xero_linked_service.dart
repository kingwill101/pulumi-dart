import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Xero Service linked service.
class const XeroLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Properties used to connect to Xero. It is mutually exclusive with any other properties in the linked service. Type: object.
  final pulumi.Input<dynamic>? connectionProperties,

  /// The consumer key associated with the Xero application.
  final pulumi.Input<dynamic>? consumerKey,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the Xero server. (i.e. api.xero.com)
  final pulumi.Input<dynamic>? host,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The private key from the .pem file that was generated for your Xero private application. You must include all the text from the .pem file, including the Unix line endings(
  /// ).
  final pulumi.Input<dynamic>? privateKey,

  /// Type of linked service.
  /// Expected value is 'Xero'.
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
  /// Typed view of [consumerKey].
  pulumi.Output<XeroLinkedServiceConsumerKeyUnion?>? get consumerKeyValue =>
      switch (consumerKey) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<XeroLinkedServiceConsumerKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : XeroLinkedServiceConsumerKeyUnion.fromValue(value),
          ),
      };

  /// Typed view of [privateKey].
  pulumi.Output<XeroLinkedServicePrivateKeyUnion?>? get privateKeyValue =>
      switch (privateKey) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<XeroLinkedServicePrivateKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : XeroLinkedServicePrivateKeyUnion.fromValue(value),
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
      'connectionProperties': ?connectionProperties,
      'consumerKey': ?consumerKey,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'host': ?host,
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
      'type': type,
      'useEncryptedEndpoints': ?useEncryptedEndpoints,
      'useHostVerification': ?useHostVerification,
      'usePeerVerification': ?usePeerVerification,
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
      connectionProperties: pulumi.decodeOptionalInput(
        map['connectionProperties'],
        (value) => value,
      ),
      consumerKey: pulumi.decodeOptionalInput(
        map['consumerKey'],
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
      host: pulumi.decodeOptionalInput(map['host'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        (value) => value,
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
sealed class XeroLinkedServiceConsumerKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    XeroLinkedServiceConsumerKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      XeroLinkedServiceConsumerKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => XeroLinkedServiceConsumerKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      XeroLinkedServiceConsumerKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid XeroLinkedServiceConsumerKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      XeroLinkedServiceConsumerKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => XeroLinkedServiceConsumerKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown XeroLinkedServiceConsumerKeyUnion discriminator',
    ),
  };
}

final class const XeroLinkedServiceConsumerKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends XeroLinkedServiceConsumerKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const XeroLinkedServiceConsumerKeyUnionAsSecureString(
  final SecureString value,
) extends XeroLinkedServiceConsumerKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class XeroLinkedServicePrivateKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    XeroLinkedServicePrivateKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      XeroLinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => XeroLinkedServicePrivateKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      XeroLinkedServicePrivateKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid XeroLinkedServicePrivateKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      XeroLinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => XeroLinkedServicePrivateKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown XeroLinkedServicePrivateKeyUnion discriminator',
    ),
  };
}

final class const XeroLinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends XeroLinkedServicePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const XeroLinkedServicePrivateKeyUnionAsSecureString(
  final SecureString value,
) extends XeroLinkedServicePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
