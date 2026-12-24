import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for Zendesk.
class const ZendeskLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The api token for the Zendesk source.
  final pulumi.Input<dynamic>? apiToken,

  /// The authentication type to use.
  required final pulumi.Input<dynamic> authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The password of the Zendesk source.
  final pulumi.Input<dynamic>? password,

  /// Type of linked service.
  /// Expected value is 'Zendesk'.
  required final pulumi.Input<String> type,

  /// The url to connect Zendesk source. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// The username of the Zendesk source. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [apiToken].
  pulumi.Output<ZendeskLinkedServiceApiTokenUnion?>? get apiTokenValue =>
      switch (apiToken) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ZendeskLinkedServiceApiTokenUnion?>(
            input,
            (value) => value == null
                ? null
                : ZendeskLinkedServiceApiTokenUnion.fromValue(value),
          ),
      };

  /// Typed view of [password].
  pulumi.Output<ZendeskLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ZendeskLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : ZendeskLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'apiToken': ?apiToken,
      'authenticationType': authenticationType,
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
      'type': type,
      'url': url,
      'userName': ?userName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      apiToken: pulumi.decodeOptionalInput(map['apiToken'], (value) => value),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ZendeskLinkedServiceApiTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ZendeskLinkedServiceApiTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      ZendeskLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => ZendeskLinkedServiceApiTokenUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      ZendeskLinkedServiceApiTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ZendeskLinkedServiceApiTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ZendeskLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ZendeskLinkedServiceApiTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ZendeskLinkedServiceApiTokenUnion discriminator',
    ),
  };
}

final class const ZendeskLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ZendeskLinkedServiceApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ZendeskLinkedServiceApiTokenUnionAsSecureString(
  final SecureString value,
) extends ZendeskLinkedServiceApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class ZendeskLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ZendeskLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      ZendeskLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => ZendeskLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      ZendeskLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ZendeskLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ZendeskLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ZendeskLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ZendeskLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const ZendeskLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ZendeskLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ZendeskLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends ZendeskLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
