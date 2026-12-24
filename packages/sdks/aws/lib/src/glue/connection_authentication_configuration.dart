// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_authentication_configuration_basic_authentication_credentials.dart';
import 'connection_authentication_configuration_oauth2_properties.dart';

class const ConnectionAuthenticationConfiguration({
  /// Type of authentication. Valid values: `BASIC`, `CUSTOM`, `IAM`, `OAUTH2`.
  required final pulumi.Input<String> authenticationType,

  /// Basic authentication credentials. See `basicAuthenticationCredentials` below.
  final pulumi.Input<
    ConnectionAuthenticationConfigurationBasicAuthenticationCredentials?
  >?
  basicAuthenticationCredentials,

  /// Map of custom authentication credentials.
  final pulumi.Input<Map<String, String>?>? customAuthenticationCredentials,

  /// ARN of the KMS key used for encryption.
  final pulumi.Input<String?>? kmsKeyArn,

  /// OAuth2 properties. See `oauth2Properties` below.
  final pulumi.Input<ConnectionAuthenticationConfigurationOauth2Properties?>?
  oauth2Properties,

  /// ARN of the Secrets Manager secret containing credentials.
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'basicAuthenticationCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthenticationConfigurationBasicAuthenticationCredentials,
            Map<String, dynamic>
          >(basicAuthenticationCredentials, (value) => value.toMap()),
      'customAuthenticationCredentials': ?customAuthenticationCredentials,
      'kmsKeyArn': ?kmsKeyArn,
      'oauth2Properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthenticationConfigurationOauth2Properties,
            Map<String, dynamic>
          >(oauth2Properties, (value) => value.toMap()),
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      basicAuthenticationCredentials: pulumi.decodeOptionalObjectInput(
        map['basicAuthenticationCredentials'],
        ConnectionAuthenticationConfigurationBasicAuthenticationCredentials
            .fromMap,
      ),
      customAuthenticationCredentials: pulumi.decodeOptionalInput(
        map['customAuthenticationCredentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      oauth2Properties: pulumi.decodeOptionalObjectInput(
        map['oauth2Properties'],
        ConnectionAuthenticationConfigurationOauth2Properties.fromMap,
      ),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
