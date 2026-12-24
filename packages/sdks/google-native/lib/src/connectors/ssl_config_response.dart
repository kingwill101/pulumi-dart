// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_variable_response.dart';
import 'secret_response.dart';

/// SSL Configuration of a connection
class const SslConfigResponse({
  /// Additional SSL related field values
  required final pulumi.Input<List<ConfigVariableResponse>> additionalVariables,

  /// Type of Client Cert (PEM/JKS/.. etc.)
  required final pulumi.Input<String> clientCertType,

  /// Client Certificate
  required final pulumi.Input<SecretResponse> clientCertificate,

  /// Client Private Key
  required final pulumi.Input<SecretResponse> clientPrivateKey,

  /// Secret containing the passphrase protecting the Client Private Key
  required final pulumi.Input<SecretResponse> clientPrivateKeyPass,

  /// Private Server Certificate. Needs to be specified if trust model is `PRIVATE`.
  required final pulumi.Input<SecretResponse> privateServerCertificate,

  /// Type of Server Cert (PEM/JKS/.. etc.)
  required final pulumi.Input<String> serverCertType,

  /// Trust Model of the SSL connection
  required final pulumi.Input<String> trustModel,

  /// Controls the ssl type for the given connector version.
  required final pulumi.Input<String> type,

  /// Bool for enabling SSL
  required final pulumi.Input<bool> useSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          pulumi.Input.mapInputValue<
            List<ConfigVariableResponse>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientCertType': clientCertType,
      'clientCertificate':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            clientCertificate,
            (value) => value.toMap(),
          ),
      'clientPrivateKey':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            clientPrivateKey,
            (value) => value.toMap(),
          ),
      'clientPrivateKeyPass':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            clientPrivateKeyPass,
            (value) => value.toMap(),
          ),
      'privateServerCertificate':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            privateServerCertificate,
            (value) => value.toMap(),
          ),
      'serverCertType': serverCertType,
      'trustModel': trustModel,
      'type': type,
      'useSsl': useSsl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeInput(
        map['additionalVariables'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigVariableResponse.fromMap),
      ),
      clientCertType: pulumi.decodeInput(
        map['clientCertType'],
        pulumi.decodeString,
      ),
      clientCertificate: pulumi.decodeObjectInput(
        map['clientCertificate'],
        SecretResponse.fromMap,
      ),
      clientPrivateKey: pulumi.decodeObjectInput(
        map['clientPrivateKey'],
        SecretResponse.fromMap,
      ),
      clientPrivateKeyPass: pulumi.decodeObjectInput(
        map['clientPrivateKeyPass'],
        SecretResponse.fromMap,
      ),
      privateServerCertificate: pulumi.decodeObjectInput(
        map['privateServerCertificate'],
        SecretResponse.fromMap,
      ),
      serverCertType: pulumi.decodeInput(
        map['serverCertType'],
        pulumi.decodeString,
      ),
      trustModel: pulumi.decodeInput(map['trustModel'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useSsl: pulumi.decodeInput(map['useSsl'], pulumi.decodeBool),
    );
  }
}
