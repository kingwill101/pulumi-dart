import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// A linked service for an SSH File Transfer Protocol (SFTP) server.
class const SftpServerLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type to be used to connect to the FTP server.
  final pulumi.Input<String?>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The SFTP server host name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> host,

  /// The host key finger-print of the SFTP server. When SkipHostKeyValidation is false, HostKeyFingerprint should be specified. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? hostKeyFingerprint,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<SftpServerLinkedServiceResponsePassPhraseUnion?>?
  get passPhraseValue => switch (passPhrase) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SftpServerLinkedServiceResponsePassPhraseUnion?>(
        input,
        (value) => value == null
            ? null
            : SftpServerLinkedServiceResponsePassPhraseUnion.fromValue(value),
      ),
  };

  /// Typed view of [password].
  pulumi.Output<SftpServerLinkedServiceResponsePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SftpServerLinkedServiceResponsePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : SftpServerLinkedServiceResponsePasswordUnion.fromValue(value),
      ),
  };

  /// Typed view of [privateKeyContent].
  pulumi.Output<SftpServerLinkedServiceResponsePrivateKeyContentUnion?>?
  get privateKeyContentValue => switch (privateKeyContent) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SftpServerLinkedServiceResponsePrivateKeyContentUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SftpServerLinkedServiceResponsePrivateKeyContentUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'host': host,
      'hostKeyFingerprint': ?hostKeyFingerprint,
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
        pulumi.decodeString,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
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
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class SftpServerLinkedServiceResponsePassPhraseUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SftpServerLinkedServiceResponsePassPhraseUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SftpServerLinkedServiceResponsePassPhraseUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SftpServerLinkedServiceResponsePassPhraseUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SftpServerLinkedServiceResponsePassPhraseUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SftpServerLinkedServiceResponsePassPhraseUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SftpServerLinkedServiceResponsePassPhraseUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SftpServerLinkedServiceResponsePassPhraseUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SftpServerLinkedServiceResponsePassPhraseUnion discriminator',
    ),
  };
}

final class const SftpServerLinkedServiceResponsePassPhraseUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SftpServerLinkedServiceResponsePassPhraseUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SftpServerLinkedServiceResponsePassPhraseUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SftpServerLinkedServiceResponsePassPhraseUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SftpServerLinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SftpServerLinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SftpServerLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SftpServerLinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SftpServerLinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SftpServerLinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SftpServerLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SftpServerLinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SftpServerLinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const SftpServerLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SftpServerLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SftpServerLinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SftpServerLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SftpServerLinkedServiceResponsePrivateKeyContentUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SftpServerLinkedServiceResponsePrivateKeyContentUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SftpServerLinkedServiceResponsePrivateKeyContentUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SftpServerLinkedServiceResponsePrivateKeyContentUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SftpServerLinkedServiceResponsePrivateKeyContentUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SftpServerLinkedServiceResponsePrivateKeyContentUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SftpServerLinkedServiceResponsePrivateKeyContentUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SftpServerLinkedServiceResponsePrivateKeyContentUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SftpServerLinkedServiceResponsePrivateKeyContentUnion discriminator',
    ),
  };
}

final class const SftpServerLinkedServiceResponsePrivateKeyContentUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SftpServerLinkedServiceResponsePrivateKeyContentUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SftpServerLinkedServiceResponsePrivateKeyContentUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SftpServerLinkedServiceResponsePrivateKeyContentUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
