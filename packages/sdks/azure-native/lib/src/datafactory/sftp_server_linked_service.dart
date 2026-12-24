import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// A linked service for an SSH File Transfer Protocol (SFTP) server.
class const SftpServerLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type to be used to connect to the FTP server.
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The SFTP server host name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> host,

  /// The host key finger-print of the SFTP server. When SkipHostKeyValidation is false, HostKeyFingerprint should be specified. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? hostKeyFingerprint,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The password to decrypt the SSH private key if the SSH private key is encrypted.
  final pulumi.Input<dynamic>? passPhrase,

  /// Password to logon the SFTP server for Basic authentication.
  final pulumi.Input<dynamic>? password,

  /// The TCP port number that the SFTP server uses to listen for client connections. Default value is 22. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? port,

  /// Base64 encoded SSH private key content for SshPublicKey authentication. For on-premises copy with SshPublicKey authentication, either PrivateKeyPath or PrivateKeyContent should be specified. SSH private key should be OpenSSH format.
  final pulumi.Input<dynamic>? privateKeyContent,

  /// The SSH private key file path for SshPublicKey authentication. Only valid for on-premises copy. For on-premises copy with SshPublicKey authentication, either PrivateKeyPath or PrivateKeyContent should be specified. SSH private key should be OpenSSH format. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? privateKeyPath,

  /// If true, skip the SSH host key validation. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? skipHostKeyValidation,

  /// Type of linked service.
  /// Expected value is 'Sftp'.
  required final pulumi.Input<String> type,

  /// The username used to log on to the SFTP server. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [passPhrase].
  pulumi.Output<SftpServerLinkedServicePassPhraseUnion?>? get passPhraseValue =>
      switch (passPhrase) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SftpServerLinkedServicePassPhraseUnion?>(
            input,
            (value) => value == null
                ? null
                : SftpServerLinkedServicePassPhraseUnion.fromValue(value),
          ),
      };

  /// Typed view of [password].
  pulumi.Output<SftpServerLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SftpServerLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : SftpServerLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  /// Typed view of [privateKeyContent].
  pulumi.Output<SftpServerLinkedServicePrivateKeyContentUnion?>?
  get privateKeyContentValue => switch (privateKeyContent) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SftpServerLinkedServicePrivateKeyContentUnion?>(
        input,
        (value) => value == null
            ? null
            : SftpServerLinkedServicePrivateKeyContentUnion.fromValue(value),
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
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'host': host,
      'hostKeyFingerprint': ?hostKeyFingerprint,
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
      'passPhrase': ?passPhrase,
      'password': ?password,
      'port': ?port,
      'privateKeyContent': ?privateKeyContent,
      'privateKeyPath': ?privateKeyPath,
      'skipHostKeyValidation': ?skipHostKeyValidation,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], (value) => value),
      hostKeyFingerprint: pulumi.decodeOptionalInput(
        map['hostKeyFingerprint'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      passPhrase: pulumi.decodeOptionalInput(
        map['passPhrase'],
        (value) => value,
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      privateKeyContent: pulumi.decodeOptionalInput(
        map['privateKeyContent'],
        (value) => value,
      ),
      privateKeyPath: pulumi.decodeOptionalInput(
        map['privateKeyPath'],
        (value) => value,
      ),
      skipHostKeyValidation: pulumi.decodeOptionalInput(
        map['skipHostKeyValidation'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SftpServerLinkedServicePassPhraseUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SftpServerLinkedServicePassPhraseUnion item => item,
    AzureKeyVaultSecretReference item =>
      SftpServerLinkedServicePassPhraseUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => SftpServerLinkedServicePassPhraseUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      SftpServerLinkedServicePassPhraseUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SftpServerLinkedServicePassPhraseUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SftpServerLinkedServicePassPhraseUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SftpServerLinkedServicePassPhraseUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SftpServerLinkedServicePassPhraseUnion discriminator',
    ),
  };
}

final class const SftpServerLinkedServicePassPhraseUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SftpServerLinkedServicePassPhraseUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SftpServerLinkedServicePassPhraseUnionAsSecureString(
  final SecureString value,
) extends SftpServerLinkedServicePassPhraseUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SftpServerLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SftpServerLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      SftpServerLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => SftpServerLinkedServicePasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      SftpServerLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SftpServerLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SftpServerLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SftpServerLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SftpServerLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const SftpServerLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SftpServerLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SftpServerLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends SftpServerLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SftpServerLinkedServicePrivateKeyContentUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SftpServerLinkedServicePrivateKeyContentUnion item => item,
    AzureKeyVaultSecretReference item =>
      SftpServerLinkedServicePrivateKeyContentUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SftpServerLinkedServicePrivateKeyContentUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SftpServerLinkedServicePrivateKeyContentUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SftpServerLinkedServicePrivateKeyContentUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SftpServerLinkedServicePrivateKeyContentUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SftpServerLinkedServicePrivateKeyContentUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SftpServerLinkedServicePrivateKeyContentUnion discriminator',
    ),
  };
}

final class const SftpServerLinkedServicePrivateKeyContentUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SftpServerLinkedServicePrivateKeyContentUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SftpServerLinkedServicePrivateKeyContentUnionAsSecureString(
  final SecureString value,
) extends SftpServerLinkedServicePrivateKeyContentUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
