import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for TeamDesk.
class const TeamDeskLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The api token for the TeamDesk source.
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

  /// The password of the TeamDesk source.
  final pulumi.Input<dynamic>? password,

  /// Type of linked service.
  /// Expected value is 'TeamDesk'.
  required final pulumi.Input<String> type,

  /// The url to connect TeamDesk source. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// The username of the TeamDesk source. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [apiToken].
  pulumi.Output<TeamDeskLinkedServiceApiTokenUnion?>? get apiTokenValue =>
      switch (apiToken) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<TeamDeskLinkedServiceApiTokenUnion?>(
            input,
            (value) => value == null
                ? null
                : TeamDeskLinkedServiceApiTokenUnion.fromValue(value),
          ),
      };

  /// Typed view of [password].
  pulumi.Output<TeamDeskLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<TeamDeskLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : TeamDeskLinkedServicePasswordUnion.fromValue(value),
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
sealed class TeamDeskLinkedServiceApiTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TeamDeskLinkedServiceApiTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      TeamDeskLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => TeamDeskLinkedServiceApiTokenUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      TeamDeskLinkedServiceApiTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid TeamDeskLinkedServiceApiTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      TeamDeskLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => TeamDeskLinkedServiceApiTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown TeamDeskLinkedServiceApiTokenUnion discriminator',
    ),
  };
}

final class const TeamDeskLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends TeamDeskLinkedServiceApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const TeamDeskLinkedServiceApiTokenUnionAsSecureString(
  final SecureString value,
) extends TeamDeskLinkedServiceApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class TeamDeskLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TeamDeskLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      TeamDeskLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => TeamDeskLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      TeamDeskLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid TeamDeskLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      TeamDeskLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => TeamDeskLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown TeamDeskLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const TeamDeskLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends TeamDeskLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const TeamDeskLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends TeamDeskLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
