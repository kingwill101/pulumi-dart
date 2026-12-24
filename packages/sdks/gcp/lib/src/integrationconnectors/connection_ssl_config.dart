// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_ssl_config_additional_variable.dart';
import 'connection_ssl_config_client_certificate.dart';
import 'connection_ssl_config_client_private_key.dart';
import 'connection_ssl_config_client_private_key_pass.dart';
import 'connection_ssl_config_private_server_certificate.dart';

class const ConnectionSslConfig({
  /// Additional SSL related field values.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionSslConfigAdditionalVariable>?>?
  additionalVariables,

  /// Type of Client Cert (PEM/JKS/.. etc.)
  /// Possible values are: `PEM`.
  final pulumi.Input<String?>? clientCertType,

  /// Client Certificate
  /// Structure is documented below.
  final pulumi.Input<ConnectionSslConfigClientCertificate?>? clientCertificate,

  /// Client Private Key
  /// Structure is documented below.
  final pulumi.Input<ConnectionSslConfigClientPrivateKey?>? clientPrivateKey,

  /// Secret containing the passphrase protecting the Client Private Key
  /// Structure is documented below.
  final pulumi.Input<ConnectionSslConfigClientPrivateKeyPass?>?
  clientPrivateKeyPass,

  /// Private Server Certificate. Needs to be specified if trust model is PRIVATE.
  /// Structure is documented below.
  final pulumi.Input<ConnectionSslConfigPrivateServerCertificate?>?
  privateServerCertificate,

  /// Type of Server Cert (PEM/JKS/.. etc.)
  /// Possible values are: `PEM`.
  final pulumi.Input<String?>? serverCertType,

  /// Enum for Trust Model
  /// Possible values are: `PUBLIC`, `PRIVATE`, `INSECURE`.
  final pulumi.Input<String?>? trustModel,

  /// Enum for controlling the SSL Type (TLS/MTLS)
  /// Possible values are: `TLS`, `MTLS`.
  required final pulumi.Input<String> type,

  /// Bool for enabling SSL
  final pulumi.Input<bool?>? useSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionSslConfigAdditionalVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionSslConfigAdditionalVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientCertType': ?clientCertType,
      'clientCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSslConfigClientCertificate,
            Map<String, dynamic>
          >(clientCertificate, (value) => value.toMap()),
      'clientPrivateKey':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSslConfigClientPrivateKey,
            Map<String, dynamic>
          >(clientPrivateKey, (value) => value.toMap()),
      'clientPrivateKeyPass':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSslConfigClientPrivateKeyPass,
            Map<String, dynamic>
          >(clientPrivateKeyPass, (value) => value.toMap()),
      'privateServerCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSslConfigPrivateServerCertificate,
            Map<String, dynamic>
          >(privateServerCertificate, (value) => value.toMap()),
      'serverCertType': ?serverCertType,
      'trustModel': ?trustModel,
      'type': type,
      'useSsl': ?useSsl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionSslConfigAdditionalVariable.fromMap,
        ),
      ),
      clientCertType: pulumi.decodeOptionalInput(
        map['clientCertType'],
        pulumi.decodeString,
      ),
      clientCertificate: pulumi.decodeOptionalObjectInput(
        map['clientCertificate'],
        ConnectionSslConfigClientCertificate.fromMap,
      ),
      clientPrivateKey: pulumi.decodeOptionalObjectInput(
        map['clientPrivateKey'],
        ConnectionSslConfigClientPrivateKey.fromMap,
      ),
      clientPrivateKeyPass: pulumi.decodeOptionalObjectInput(
        map['clientPrivateKeyPass'],
        ConnectionSslConfigClientPrivateKeyPass.fromMap,
      ),
      privateServerCertificate: pulumi.decodeOptionalObjectInput(
        map['privateServerCertificate'],
        ConnectionSslConfigPrivateServerCertificate.fromMap,
      ),
      serverCertType: pulumi.decodeOptionalInput(
        map['serverCertType'],
        pulumi.decodeString,
      ),
      trustModel: pulumi.decodeOptionalInput(
        map['trustModel'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useSsl: pulumi.decodeOptionalInput(map['useSsl'], pulumi.decodeBool),
    );
  }
}
