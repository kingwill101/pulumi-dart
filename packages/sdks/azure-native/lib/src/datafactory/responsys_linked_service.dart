import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Responsys linked service.
class const ResponsysLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The client ID associated with the Responsys application. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> clientId,

  /// The client secret associated with the Responsys application. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the Responsys server.
  required final pulumi.Input<dynamic> endpoint,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'Responsys'.
  required final pulumi.Input<String> type,

  /// Specifies whether the data source endpoints are encrypted using HTTPS. The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useEncryptedEndpoints,

  /// Specifies whether to require the host name in the server's certificate to match the host name of the server when connecting over SSL. The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useHostVerification,

  /// Specifies whether to verify the identity of the server when connecting over SSL. The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? usePeerVerification,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [clientSecret].
  pulumi.Output<ResponsysLinkedServiceClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ResponsysLinkedServiceClientSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : ResponsysLinkedServiceClientSecretUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'endpoint': endpoint,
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
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      clientId: pulumi.decodeInput(map['clientId'], (value) => value),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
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
      endpoint: pulumi.decodeInput(map['endpoint'], (value) => value),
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
sealed class ResponsysLinkedServiceClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ResponsysLinkedServiceClientSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      ResponsysLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => ResponsysLinkedServiceClientSecretUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ResponsysLinkedServiceClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ResponsysLinkedServiceClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ResponsysLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ResponsysLinkedServiceClientSecretUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ResponsysLinkedServiceClientSecretUnion discriminator',
    ),
  };
}

final class const ResponsysLinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ResponsysLinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ResponsysLinkedServiceClientSecretUnionAsSecureString(
  final SecureString value,
) extends ResponsysLinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
