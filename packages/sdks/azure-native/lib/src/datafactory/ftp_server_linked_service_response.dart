import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// A FTP server Linked Service.
class const FtpServerLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type to be used to connect to the FTP server.
  final pulumi.Input<String?>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// If true, validate the FTP server SSL certificate when connect over SSL/TLS channel. Default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableServerCertificateValidation,

  /// If true, connect to the FTP server over SSL/TLS channel. Default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableSsl,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Host name of the FTP server. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> host,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Password to logon the FTP server.
  final pulumi.Input<dynamic>? password,

  /// The TCP port number that the FTP server uses to listen for client connections. Default value is 21. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? port,

  /// Type of linked service.
  /// Expected value is 'FtpServer'.
  required final pulumi.Input<String> type,

  /// Username to logon the FTP server. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<FtpServerLinkedServiceResponsePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<FtpServerLinkedServiceResponsePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : FtpServerLinkedServiceResponsePasswordUnion.fromValue(value),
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
      'enableServerCertificateValidation': ?enableServerCertificateValidation,
      'enableSsl': ?enableSsl,
      'encryptedCredential': ?encryptedCredential,
      'host': host,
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
      'password': ?password,
      'port': ?port,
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
      enableServerCertificateValidation: pulumi.decodeOptionalInput(
        map['enableServerCertificateValidation'],
        (value) => value,
      ),
      enableSsl: pulumi.decodeOptionalInput(map['enableSsl'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class FtpServerLinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FtpServerLinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      FtpServerLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      FtpServerLinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      FtpServerLinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FtpServerLinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      FtpServerLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      FtpServerLinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FtpServerLinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const FtpServerLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends FtpServerLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const FtpServerLinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends FtpServerLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
