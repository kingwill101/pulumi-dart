// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connection_authentication_configuration_basic_authentication_credential.dart';
import 'get_connection_authentication_configuration_oauth2_property.dart';

class const GetConnectionAuthenticationConfiguration({
  /// Type of authentication used for the connection.
  required final pulumi.Input<String> authenticationType,

  /// Basic authentication credentials. See `basicAuthenticationCredentials` Block for details.
  required final pulumi.Input<
    List<GetConnectionAuthenticationConfigurationBasicAuthenticationCredential>
  >
  basicAuthenticationCredentials,

  /// Map of credentials used when the authentication type is custom authentication.
  required final pulumi.Input<Map<String, String>>
  customAuthenticationCredentials,

  /// ARN of the KMS key used to encrypt the connection.
  required final pulumi.Input<String> kmsKeyArn,

  /// OAuth2 properties. See `oauth2Properties` Block for details.
  required final pulumi.Input<
    List<GetConnectionAuthenticationConfigurationOauth2Property>
  >
  oauth2Properties,

  /// ARN of the secret used for authentication.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'basicAuthenticationCredentials':
          pulumi.Input.mapInputValue<
            List<
              GetConnectionAuthenticationConfigurationBasicAuthenticationCredential
            >,
            List<Map<String, dynamic>>
          >(
            basicAuthenticationCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectionAuthenticationConfigurationBasicAuthenticationCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customAuthenticationCredentials': customAuthenticationCredentials,
      'kmsKeyArn': kmsKeyArn,
      'oauth2Properties':
          pulumi.Input.mapInputValue<
            List<GetConnectionAuthenticationConfigurationOauth2Property>,
            List<Map<String, dynamic>>
          >(
            oauth2Properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectionAuthenticationConfigurationOauth2Property,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretArn': secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      basicAuthenticationCredentials: pulumi.decodeInput(
        map['basicAuthenticationCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionAuthenticationConfigurationBasicAuthenticationCredential
              .fromMap,
        ),
      ),
      customAuthenticationCredentials: pulumi.decodeInput(
        map['customAuthenticationCredentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
      oauth2Properties: pulumi.decodeInput(
        map['oauth2Properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionAuthenticationConfigurationOauth2Property.fromMap,
        ),
      ),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
