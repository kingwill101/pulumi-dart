import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// SAP ODP Linked Service.
class const SapOdpLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Client ID of the client on the SAP system where the table is located. (Usually a three-digit decimal number represented as a string) Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Language of the SAP system where the table is located. The default value is EN. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? language,

  /// The Logon Group for the SAP System. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? logonGroup,

  /// The hostname of the SAP Message Server. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? messageServer,

  /// The service name or port number of the Message Server. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? messageServerService,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Password to access the SAP server where the table is located.
  final pulumi.Input<dynamic>? password,

  /// Host name of the SAP instance where the table is located. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? server,

  /// External security product's library to access the SAP server where the table is located. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sncLibraryPath,

  /// SNC activation flag (Boolean) to access the SAP server where the table is located. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? sncMode,

  /// Initiator's SNC name to access the SAP server where the table is located. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sncMyName,

  /// Communication partner's SNC name to access the SAP server where the table is located. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sncPartnerName,

  /// SNC Quality of Protection. Allowed value include: 1, 2, 3, 8, 9. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sncQop,

  /// The subscriber name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? subscriberName,

  /// SystemID of the SAP system where the table is located. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? systemId,

  /// System number of the SAP system where the table is located. (Usually a two-digit decimal number represented as a string.) Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? systemNumber,

  /// Type of linked service.
  /// Expected value is 'SapOdp'.
  required final pulumi.Input<String> type,

  /// Username to access the SAP server where the table is located. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,

  /// SNC X509 certificate file path. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? x509CertificatePath,
}) {
  /// Typed view of [password].
  pulumi.Output<SapOdpLinkedServiceResponsePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SapOdpLinkedServiceResponsePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : SapOdpLinkedServiceResponsePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'clientId': ?clientId,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'language': ?language,
      'logonGroup': ?logonGroup,
      'messageServer': ?messageServer,
      'messageServerService': ?messageServerService,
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
      'server': ?server,
      'sncLibraryPath': ?sncLibraryPath,
      'sncMode': ?sncMode,
      'sncMyName': ?sncMyName,
      'sncPartnerName': ?sncPartnerName,
      'sncQop': ?sncQop,
      'subscriberName': ?subscriberName,
      'systemId': ?systemId,
      'systemNumber': ?systemNumber,
      'type': type,
      'userName': ?userName,
      'version': ?version,
      'x509CertificatePath': ?x509CertificatePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      clientId: pulumi.decodeOptionalInput(map['clientId'], (value) => value),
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
      language: pulumi.decodeOptionalInput(map['language'], (value) => value),
      logonGroup: pulumi.decodeOptionalInput(
        map['logonGroup'],
        (value) => value,
      ),
      messageServer: pulumi.decodeOptionalInput(
        map['messageServer'],
        (value) => value,
      ),
      messageServerService: pulumi.decodeOptionalInput(
        map['messageServerService'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      sncLibraryPath: pulumi.decodeOptionalInput(
        map['sncLibraryPath'],
        (value) => value,
      ),
      sncMode: pulumi.decodeOptionalInput(map['sncMode'], (value) => value),
      sncMyName: pulumi.decodeOptionalInput(map['sncMyName'], (value) => value),
      sncPartnerName: pulumi.decodeOptionalInput(
        map['sncPartnerName'],
        (value) => value,
      ),
      sncQop: pulumi.decodeOptionalInput(map['sncQop'], (value) => value),
      subscriberName: pulumi.decodeOptionalInput(
        map['subscriberName'],
        (value) => value,
      ),
      systemId: pulumi.decodeOptionalInput(map['systemId'], (value) => value),
      systemNumber: pulumi.decodeOptionalInput(
        map['systemNumber'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      x509CertificatePath: pulumi.decodeOptionalInput(
        map['x509CertificatePath'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SapOdpLinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SapOdpLinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SapOdpLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SapOdpLinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SapOdpLinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SapOdpLinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SapOdpLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SapOdpLinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SapOdpLinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const SapOdpLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SapOdpLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SapOdpLinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SapOdpLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
