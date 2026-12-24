// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_variable.dart';
import 'secret.dart';
import 'ssl_config_client_cert_type.dart';
import 'ssl_config_server_cert_type.dart';
import 'ssl_config_trust_model.dart';
import 'ssl_config_type.dart';

/// SSL Configuration of a connection
class const SslConfig({
  /// Additional SSL related field values
  final pulumi.Input<List<ConfigVariable>?>? additionalVariables,

  /// Type of Client Cert (PEM/JKS/.. etc.)
  final pulumi.Input<SslConfigClientCertType?>? clientCertType,

  /// Client Certificate
  final pulumi.Input<Secret?>? clientCertificate,

  /// Client Private Key
  final pulumi.Input<Secret?>? clientPrivateKey,

  /// Secret containing the passphrase protecting the Client Private Key
  final pulumi.Input<Secret?>? clientPrivateKeyPass,

  /// Private Server Certificate. Needs to be specified if trust model is `PRIVATE`.
  final pulumi.Input<Secret?>? privateServerCertificate,

  /// Type of Server Cert (PEM/JKS/.. etc.)
  final pulumi.Input<SslConfigServerCertType?>? serverCertType,

  /// Trust Model of the SSL connection
  final pulumi.Input<SslConfigTrustModel?>? trustModel,

  /// Controls the ssl type for the given connector version.
  final pulumi.Input<SslConfigType?>? type,

  /// Bool for enabling SSL
  final pulumi.Input<bool?>? useSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<ConfigVariable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'clientCertType':
          ?pulumi.Input.mapOptionalInputValue<SslConfigClientCertType, String>(
            clientCertType,
            (value) => value.wireValue,
          ),
      'clientCertificate':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            clientCertificate,
            (value) => value.toMap(),
          ),
      'clientPrivateKey':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            clientPrivateKey,
            (value) => value.toMap(),
          ),
      'clientPrivateKeyPass':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            clientPrivateKeyPass,
            (value) => value.toMap(),
          ),
      'privateServerCertificate':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            privateServerCertificate,
            (value) => value.toMap(),
          ),
      'serverCertType':
          ?pulumi.Input.mapOptionalInputValue<SslConfigServerCertType, String>(
            serverCertType,
            (value) => value.wireValue,
          ),
      'trustModel':
          ?pulumi.Input.mapOptionalInputValue<SslConfigTrustModel, String>(
            trustModel,
            (value) => value.wireValue,
          ),
      'type': ?pulumi.Input.mapOptionalInputValue<SslConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
      'useSsl': ?useSsl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(value, ConfigVariable.fromMap),
      ),
      clientCertType: pulumi.decodeEnumOptionalInput(
        map['clientCertType'],
        SslConfigClientCertType.fromValue,
      ),
      clientCertificate: pulumi.decodeOptionalObjectInput(
        map['clientCertificate'],
        Secret.fromMap,
      ),
      clientPrivateKey: pulumi.decodeOptionalObjectInput(
        map['clientPrivateKey'],
        Secret.fromMap,
      ),
      clientPrivateKeyPass: pulumi.decodeOptionalObjectInput(
        map['clientPrivateKeyPass'],
        Secret.fromMap,
      ),
      privateServerCertificate: pulumi.decodeOptionalObjectInput(
        map['privateServerCertificate'],
        Secret.fromMap,
      ),
      serverCertType: pulumi.decodeEnumOptionalInput(
        map['serverCertType'],
        SslConfigServerCertType.fromValue,
      ),
      trustModel: pulumi.decodeEnumOptionalInput(
        map['trustModel'],
        SslConfigTrustModel.fromValue,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        SslConfigType.fromValue,
      ),
      useSsl: pulumi.decodeOptionalInput(map['useSsl'], pulumi.decodeBool),
    );
  }
}
