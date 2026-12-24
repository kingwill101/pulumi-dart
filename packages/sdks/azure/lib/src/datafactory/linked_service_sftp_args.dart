// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_sftp_key_vault_password.dart';
import 'linked_service_sftp_key_vault_private_key_content_base64.dart';
import 'linked_service_sftp_key_vault_private_key_passphrase.dart';

/// {@template pulumi_datafactory_linked_service_sftp_linked_service_sftp_args_doc}
/// The set of arguments for LinkedServiceSftp.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_sftp_linked_service_sftp_args_doc}
class const LinkedServiceSftpArgs({
  /// A map of additional properties to associate with the Data Factory Linked Service.
  ///
  /// The following supported arguments are specific to SFTP Linked Service:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service.
  final pulumi.Input<List<String>?>? annotations,

  /// The type of authentication used to connect to the SFTP server. Valid options are `MultiFactor`, `Basic` and `SshPublicKey`.
  required final pulumi.Input<String> authenticationType,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service.
  final pulumi.Input<String?>? description,

  /// The SFTP server hostname.
  required final pulumi.Input<String> host,

  /// The host key fingerprint of the SFTP server.
  final pulumi.Input<String?>? hostKeyFingerprint,

  /// The name of the integration runtime to associate with the Data Factory Linked Service.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// A `keyVaultPassword` block as defined below.
  ///
  /// &gt; **Note:** Either `password` or `keyVaultPassword` is required when `authenticationType` is set to `Basic`.
  final pulumi.Input<List<LinkedServiceSftpKeyVaultPassword>?>?
  keyVaultPasswords,

  /// A `keyVaultPrivateKeyContentBase64` block as defined below.
  final pulumi.Input<LinkedServiceSftpKeyVaultPrivateKeyContentBase64?>?
  keyVaultPrivateKeyContentBase64,

  /// A `keyVaultPrivateKeyPassphrase` block as defined below.
  ///
  /// &gt; **Note:** One of `privateKeyContentBase64` or `privateKeyPath` (or their Key Vault equivalent) is required when `authenticationType` is set to `SshPublicKey`.
  final pulumi.Input<LinkedServiceSftpKeyVaultPrivateKeyPassphrase?>?
  keyVaultPrivateKeyPassphrase,

  /// Specifies the name of the Data Factory Linked Service. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Password to log on to the SFTP Server for Basic Authentication.
  final pulumi.Input<String?>? password,

  /// The TCP port number that the SFTP server uses to listen for client connection. Default value is 22.
  required final pulumi.Input<int> port,

  /// The Base64 encoded private key content in OpenSSH format used to log on to the SFTP server.
  final pulumi.Input<String?>? privateKeyContentBase64,

  /// The passphrase for the private key if the key is encrypted.
  final pulumi.Input<String?>? privateKeyPassphrase,

  /// The absolute path to the private key file that the self-hosted integration runtime can access.
  ///
  /// &gt; **Note:** `privateKeyPath` only applies when using a self-hosted integration runtime (instead of the default Azure provided runtime), as indicated by supplying a value for `integrationRuntimeName`.
  final pulumi.Input<String?>? privateKeyPath,

  /// Whether to validate host key fingerprint while connecting. If set to `false`, `hostKeyFingerprint` must also be set.
  final pulumi.Input<bool?>? skipHostKeyValidation,

  /// The username used to log on to the SFTP server.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'authenticationType': authenticationType,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'host': host,
      'hostKeyFingerprint': ?hostKeyFingerprint,
      'integrationRuntimeName': ?integrationRuntimeName,
      'keyVaultPasswords':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceSftpKeyVaultPassword>,
            List<Map<String, dynamic>>
          >(
            keyVaultPasswords,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceSftpKeyVaultPassword,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyVaultPrivateKeyContentBase64':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceSftpKeyVaultPrivateKeyContentBase64,
            Map<String, dynamic>
          >(keyVaultPrivateKeyContentBase64, (value) => value.toMap()),
      'keyVaultPrivateKeyPassphrase':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceSftpKeyVaultPrivateKeyPassphrase,
            Map<String, dynamic>
          >(keyVaultPrivateKeyPassphrase, (value) => value.toMap()),
      'name': ?name,
      'parameters': ?parameters,
      'password': ?password,
      'port': port,
      'privateKeyContentBase64': ?privateKeyContentBase64,
      'privateKeyPassphrase': ?privateKeyPassphrase,
      'privateKeyPath': ?privateKeyPath,
      'skipHostKeyValidation': ?skipHostKeyValidation,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      hostKeyFingerprint: pulumi.decodeOptionalInput(
        map['hostKeyFingerprint'],
        pulumi.decodeString,
      ),
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      keyVaultPasswords: pulumi.decodeOptionalInput(
        map['keyVaultPasswords'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedServiceSftpKeyVaultPassword.fromMap,
        ),
      ),
      keyVaultPrivateKeyContentBase64: pulumi.decodeOptionalObjectInput(
        map['keyVaultPrivateKeyContentBase64'],
        LinkedServiceSftpKeyVaultPrivateKeyContentBase64.fromMap,
      ),
      keyVaultPrivateKeyPassphrase: pulumi.decodeOptionalObjectInput(
        map['keyVaultPrivateKeyPassphrase'],
        LinkedServiceSftpKeyVaultPrivateKeyPassphrase.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateKeyContentBase64: pulumi.decodeOptionalInput(
        map['privateKeyContentBase64'],
        pulumi.decodeString,
      ),
      privateKeyPassphrase: pulumi.decodeOptionalInput(
        map['privateKeyPassphrase'],
        pulumi.decodeString,
      ),
      privateKeyPath: pulumi.decodeOptionalInput(
        map['privateKeyPath'],
        pulumi.decodeString,
      ),
      skipHostKeyValidation: pulumi.decodeOptionalInput(
        map['skipHostKeyValidation'],
        pulumi.decodeBool,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
