import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Microsoft Access linked service.
class const MicrosoftAccessLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Type of authentication used to connect to the Microsoft Access as ODBC data store. Possible values are: Anonymous and Basic. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// The non-access credential portion of the connection string as well as an optional encrypted credential. Type: string, or SecureString, or AzureKeyVaultSecretReference, or Expression with resultType string.
  required final pulumi.Input<dynamic> connectionString,

  /// The access credential portion of the connection string specified in driver-specific property-value format.
  final pulumi.Input<dynamic>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Password for Basic authentication.
  final pulumi.Input<dynamic>? password,

  /// Type of linked service.
  /// Expected value is 'MicrosoftAccess'.
  required final pulumi.Input<String> type,

  /// User name for Basic authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [credential].
  pulumi.Output<MicrosoftAccessLinkedServiceCredentialUnion?>?
  get credentialValue => switch (credential) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MicrosoftAccessLinkedServiceCredentialUnion?>(
        input,
        (value) => value == null
            ? null
            : MicrosoftAccessLinkedServiceCredentialUnion.fromValue(value),
      ),
  };

  /// Typed view of [password].
  pulumi.Output<MicrosoftAccessLinkedServicePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MicrosoftAccessLinkedServicePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : MicrosoftAccessLinkedServicePasswordUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': connectionString,
      'credential': ?credential,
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
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        (value) => value,
      ),
      credential: pulumi.decodeOptionalInput(
        map['credential'],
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class MicrosoftAccessLinkedServiceCredentialUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MicrosoftAccessLinkedServiceCredentialUnion item => item,
    AzureKeyVaultSecretReference item =>
      MicrosoftAccessLinkedServiceCredentialUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      MicrosoftAccessLinkedServiceCredentialUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      MicrosoftAccessLinkedServiceCredentialUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MicrosoftAccessLinkedServiceCredentialUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      MicrosoftAccessLinkedServiceCredentialUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => MicrosoftAccessLinkedServiceCredentialUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown MicrosoftAccessLinkedServiceCredentialUnion discriminator',
    ),
  };
}

final class const MicrosoftAccessLinkedServiceCredentialUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends MicrosoftAccessLinkedServiceCredentialUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const MicrosoftAccessLinkedServiceCredentialUnionAsSecureString(
  final SecureString value,
) extends MicrosoftAccessLinkedServiceCredentialUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class MicrosoftAccessLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MicrosoftAccessLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      MicrosoftAccessLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      MicrosoftAccessLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      MicrosoftAccessLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MicrosoftAccessLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      MicrosoftAccessLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => MicrosoftAccessLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown MicrosoftAccessLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const MicrosoftAccessLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends MicrosoftAccessLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const MicrosoftAccessLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends MicrosoftAccessLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
