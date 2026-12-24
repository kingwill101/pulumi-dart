import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Presto server linked service. This linked service has supported version property. The Version 1.0 is scheduled for deprecation while your pipeline will continue to run after EOL but without any bug fix or new features.
class const PrestoLinkedServiceResponse({
  /// Specifies whether to require a CA-issued SSL certificate name to match the host name of the server when connecting over SSL. The default value is false. Only used for Version 1.0.
  final pulumi.Input<dynamic>? allowHostNameCNMismatch,

  /// Specifies whether to allow self-signed certificates from the server. The default value is false. Only used for Version 1.0.
  final pulumi.Input<dynamic>? allowSelfSignedServerCert,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication mechanism used to connect to the Presto server.
  required final pulumi.Input<String> authenticationType,

  /// The catalog context for all request against the server.
  required final pulumi.Input<dynamic> catalog,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Specifies whether the connections to the server will validate server certificate, the default value is True. Only used for Version 2.0
  final pulumi.Input<dynamic>? enableServerCertificateValidation,

  /// Specifies whether the connections to the server are encrypted using SSL. The default value for legacy version is False. The default value for version 2.0 is True.
  final pulumi.Input<dynamic>? enableSsl,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The IP address or host name of the Presto server. (i.e. 192.168.222.160)
  required final pulumi.Input<dynamic> host,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The password corresponding to the user name.
  final pulumi.Input<dynamic>? password,

  /// The TCP port that the Presto server uses to listen for client connections. The default value is 8080 when disable SSL, default value is 443 when enable SSL.
  final pulumi.Input<dynamic>? port,

  /// The version of the Presto server. (i.e. 0.148-t) Only used for Version 1.0.
  final pulumi.Input<dynamic>? serverVersion,

  /// The local time zone used by the connection. Valid values for this option are specified in the IANA Time Zone Database. The default value for Version 1.0 is the client system time zone. The default value for Version 2.0 is server system timeZone
  final pulumi.Input<dynamic>? timeZoneID,

  /// The full path of the .pem file containing trusted CA certificates for verifying the server when connecting over SSL. This property can only be set when using SSL on self-hosted IR. The default value is the cacerts.pem file installed with the IR. Only used for Version 1.0.
  final pulumi.Input<dynamic>? trustedCertPath,

  /// Type of linked service.
  /// Expected value is 'Presto'.
  required final pulumi.Input<String> type,

  /// Specifies whether to use a CA certificate from the system trust store or from a specified PEM file. The default value is false. Only used for Version 1.0.
  final pulumi.Input<dynamic>? useSystemTrustStore,

  /// The user name used to connect to the Presto server.
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<PrestoLinkedServiceResponsePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<PrestoLinkedServiceResponsePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : PrestoLinkedServiceResponsePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowHostNameCNMismatch': ?allowHostNameCNMismatch,
      'allowSelfSignedServerCert': ?allowSelfSignedServerCert,
      'annotations': ?annotations,
      'authenticationType': authenticationType,
      'catalog': catalog,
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
      'serverVersion': ?serverVersion,
      'timeZoneID': ?timeZoneID,
      'trustedCertPath': ?trustedCertPath,
      'type': type,
      'useSystemTrustStore': ?useSystemTrustStore,
      'username': ?username,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowHostNameCNMismatch: pulumi.decodeOptionalInput(
        map['allowHostNameCNMismatch'],
        (value) => value,
      ),
      allowSelfSignedServerCert: pulumi.decodeOptionalInput(
        map['allowSelfSignedServerCert'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      catalog: pulumi.decodeInput(map['catalog'], (value) => value),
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
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        (value) => value,
      ),
      timeZoneID: pulumi.decodeOptionalInput(
        map['timeZoneID'],
        (value) => value,
      ),
      trustedCertPath: pulumi.decodeOptionalInput(
        map['trustedCertPath'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useSystemTrustStore: pulumi.decodeOptionalInput(
        map['useSystemTrustStore'],
        (value) => value,
      ),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class PrestoLinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PrestoLinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      PrestoLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      PrestoLinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      PrestoLinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PrestoLinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      PrestoLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      PrestoLinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PrestoLinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const PrestoLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends PrestoLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const PrestoLinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends PrestoLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
